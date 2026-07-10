# Assumptions and improvements with more time

1. I selected a local Docker container because it is reproducible and does not require a paid cloud account.
2. I treated the container as the basic Linux compute resource permitted by the task brief.
3. Terraform handles provisioning, SSH key generation, port mapping, outputs, and inventory generation.
4. Ansible uses separate `common` and `nginx` roles to keep the configuration reusable and idempotent.
5. The security hardening step disables SSH password and keyboard-interactive authentication.
6. With more time, I would add Molecule tests, Ansible linting, Terraform CI checks, and automated security scanning.
7. For production, I would use remote Terraform state, a secrets manager, monitoring, centralized logging, and stricter network controls.
