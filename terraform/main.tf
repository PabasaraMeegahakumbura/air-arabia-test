provider "docker" {}

resource "tls_private_key" "ansible" {
  algorithm = "ED25519"
}

resource "local_sensitive_file" "ansible_private_key" {
  content         = tls_private_key.ansible.private_key_openssh
  filename        = "${path.module}/../ansible/generated/ansible_key"
  file_permission = "0600"
}

resource "local_file" "ansible_public_key" {
  content         = tls_private_key.ansible.public_key_openssh
  filename        = "${path.module}/../ansible/generated/ansible_key.pub"
  file_permission = "0644"
}

resource "docker_image" "linux_lab" {
  name = var.image_name

  build {
    context = path.module

    build_args = {
      SSH_PUBLIC_KEY = tls_private_key.ansible.public_key_openssh
    }
  }

  keep_locally = true
}

resource "docker_container" "linux_lab" {
  name    = var.container_name
  image   = docker_image.linux_lab.image_id
  must_run = true
  restart = "unless-stopped"

  ports {
    internal = 22
    external = var.ssh_port
    ip       = "127.0.0.1"
    protocol = "tcp"
  }

  ports {
    internal = 80
    external = var.nginx_port
    ip       = "127.0.0.1"
    protocol = "tcp"
  }

  healthcheck {
    test         = ["CMD-SHELL", "pgrep -x sshd >/dev/null || exit 1"]
    interval     = "10s"
    timeout      = "3s"
    retries      = 5
    start_period = "5s"
  }
}

resource "local_file" "ansible_inventory" {
  content = templatefile("${path.module}/inventory.tftpl", {
    ssh_port         = var.ssh_port
    private_key_path = abspath(local_sensitive_file.ansible_private_key.filename)
    admin_user       = var.admin_user
  })

  filename        = "${path.module}/../ansible/generated/inventory.ini"
  file_permission = "0644"

  depends_on = [docker_container.linux_lab]
}
