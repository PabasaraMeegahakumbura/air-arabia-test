# Terraform + Ansible Linux Automation Task

This repository provisions a small Linux compute resource as a local Docker container and configures it with Ansible. The design keeps the exercise reproducible, low-cost, and safe to run on a laptop while demonstrating the same infrastructure-as-code workflow used for remote virtual machines.

## What it does

### Terraform

- Builds an Ubuntu 24.04 image with SSH and Python support.
- Generates an ED25519 SSH key pair for Ansible bootstrap access.
- Provisions one Docker container.
- Publishes SSH on `127.0.0.1:2222` and nginx on `127.0.0.1:8080`.
- Generates the Ansible inventory automatically.
- Exposes useful output values.

### Ansible

The playbook uses two reusable roles:

- `common`: installs baseline packages, creates the non-root `opsadmin` account, installs an SSH key, configures sudo, and disables SSH password authentication.
- `nginx`: installs nginx, deploys a templated web page, starts nginx, and validates the result.

## Architecture

```text
Terraform
  ├── builds Ubuntu Docker image
  ├── generates SSH key pair
  ├── creates Linux container
  └── generates Ansible inventory
              │ SSH on localhost:2222
              ▼
Ansible
  ├── common role
  ├── nginx role
  └── HTTP verification
              │
              ▼
       http://127.0.0.1:8080
```

## Prerequisites

- Docker Engine or Docker Desktop
- Terraform 1.5 or newer
- Ansible Core 2.15 or newer
- Linux, macOS, or WSL2 on Windows

## Run the solution

From the repository root:

```bash
cd terraform
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
```

After Terraform completes, return to the repository root and run Ansible:

```bash
cd ..
ansible-playbook ansible/playbook.yml
```

Open the deployed page:

```text
http://127.0.0.1:8080
```

Useful verification commands:

```bash
curl http://127.0.0.1:8080
ssh -i ansible/generated/ansible_key -p 2222 root@127.0.0.1
ansible all -m ping
ansible-playbook ansible/playbook.yml --check
```

## Variables

Copy the example file when different values are required:

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
```

Available variables:

| Variable | Default | Purpose |
|---|---:|---|
| `container_name` | `airarabia-linux-lab` | Docker container name |
| `image_name` | `airarabia-ubuntu-sshd:latest` | Local image name and tag |
| `ssh_port` | `2222` | Host SSH port |
| `nginx_port` | `8080` | Host HTTP port |
| `admin_user` | `opsadmin` | Non-root account created by Ansible |

## Security and design choices

- The service ports bind only to `127.0.0.1`, so they are not exposed externally.
- Terraform generates a dedicated SSH key instead of storing a password in code.
- Ansible disables password and keyboard-interactive SSH authentication.
- A non-root administrator is created with key-based access.
- The playbook is role-based and idempotent rather than a single flat file.
- The generated private key, inventory, and Terraform state are excluded from Git.

For a production environment, the private key would be stored in a secrets manager or CI/CD secret store rather than generated into the working directory. Firewall rules, monitoring, centralized logging, automated tests, and remote state locking would also be added.

## Clean up

```bash
cd terraform
terraform destroy
```
