variable "container_name" {
  description = "Name assigned to the Linux lab container."
  type        = string
  default     = "airarabia-linux-lab"
}

variable "image_name" {
  description = "Name and tag for the locally built Docker image."
  type        = string
  default     = "airarabia-ubuntu-sshd:latest"
}

variable "ssh_port" {
  description = "Host port forwarded to SSH inside the container."
  type        = number
  default     = 2222

  validation {
    condition     = var.ssh_port >= 1024 && var.ssh_port <= 65535
    error_message = "ssh_port must be between 1024 and 65535."
  }
}

variable "nginx_port" {
  description = "Host port forwarded to nginx inside the container."
  type        = number
  default     = 8080

  validation {
    condition     = var.nginx_port >= 1024 && var.nginx_port <= 65535
    error_message = "nginx_port must be between 1024 and 65535."
  }
}

variable "admin_user" {
  description = "Non-root administrator account created by Ansible."
  type        = string
  default     = "opsadmin"

  validation {
    condition     = can(regex("^[a-z_][a-z0-9_-]*$", var.admin_user))
    error_message = "admin_user must be a valid lowercase Linux username."
  }
}
