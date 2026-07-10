output "container_name" {
  description = "Name of the provisioned Docker container."
  value       = docker_container.linux_lab.name
}

output "ssh_endpoint" {
  description = "SSH endpoint used by Ansible."
  value       = "ssh -i ${local_sensitive_file.ansible_private_key.filename} -p ${var.ssh_port} root@127.0.0.1"
}

output "nginx_url" {
  description = "URL exposed after the Ansible playbook installs nginx."
  value       = "http://127.0.0.1:${var.nginx_port}"
}

output "ansible_command" {
  description = "Command to configure the resource after terraform apply."
  value       = "cd .. && ansible-playbook ansible/playbook.yml"
}
