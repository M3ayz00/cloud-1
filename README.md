# cloud-1

> 42 project — deploy a containerized WordPress stack to the cloud, fully automated.

## What it does

One command (`make up`) spins up cloud VMs and deploys a production-style WordPress site on them:

- **Terraform** (`infra/`) provisions the infrastructure — Google Cloud VMs running Ubuntu 22.04, plus a firewall opening ports 22/80/443.
- **Ansible** (`ansible/`) configures each VM — installs Docker, sets up a firewall, and rolls out the app via roles (`common`, `docker`, `firewall`, `nginx`, `wordpress`, `mariadb`, `adminer`, `compose`).
- **Docker Compose** (`docker/`) runs the app as 4 containers on a private network:

| Service | Role |
|---------|------|
| **nginx** | Reverse proxy / TLS, serves the site on 80 & 443 |
| **wordpress** | WordPress + PHP-FPM (port 9000, internal) |
| **mariadb** | Database (port 3306, internal) |
| **adminer** | Web DB admin UI (port 8080, internal) |

Data persists in named volumes (`wp_data`, `db_data`).

## Quick start

```bash
# 1. Configure
cp infra/terraform.tfvars.example infra/terraform.tfvars   # GCP project, region, SSH key...
cp docker/.env.example docker/.env                         # WordPress / DB credentials

# 2. Deploy everything (init → apply → build inventory → ansible deploy)
make up

# 3. Tear it all down
make destroy
```

### Useful `make` targets

| Target | Does |
|--------|------|
| `make tf-init` / `tf-apply` / `tf-destroy` | Terraform lifecycle |
| `make tf-ips` | Print the VM IPs |
| `make update-inventory` | Write Terraform output → Ansible inventory |
| `make deploy` | Run the Ansible playbook only |
| `make up` | Full pipeline (provision + deploy) |

## Layout

```
infra/      Terraform — GCP VMs + firewall
ansible/    Ansible playbook + roles (provisioning & app rollout)
docker/     docker-compose + per-service Dockerfiles (nginx, wordpress, mariadb, adminer)
Makefile    One-command orchestration
```

## Requirements

Terraform ≥ 1.5, Ansible, a GCP account + SSH key, and Docker (built on the VMs by Ansible).
