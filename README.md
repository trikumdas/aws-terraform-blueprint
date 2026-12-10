# AWS Multi-Environment Infrastructure Blueprint (Terraform)

[![Terraform DevSecOps CI](https://github.com/trikumdas/aws-terraform-blueprint/actions/workflows/terraform-ci.yml/badge.svg)](https://github.com/trikumdas/aws-terraform-blueprint/actions/workflows/terraform-ci.yml)

Production-grade, modular AWS infrastructure built with **Terraform 1.11+** and **AWS Provider 6.x**, featuring native S3 state locking, multi-AZ networking, auto-scaling compute, and automated DevSecOps CI checks.

## Architecture Highlights
- **Remote State Governance:** Encrypted S3 backend with native state locking (`use_lockfile = true`) and isolated state keys per environment (`dev` vs. `prod`).
- **Modular Multi-AZ VPC (`modules/vpc`):** Dynamic subnet calculation via `cidrsubnet()` across isolated public and private tiers with non-overlapping CIDRs (`10.20.0.0/16` in `dev`, `10.30.0.0/16` in `prod`).
- **Hardened Compute & Load Balancing (`modules/compute-alb`):** Application Load Balancer with `/health` checks, Auto Scaling Group self-healing, Security Group chaining (no open SSH ports), mandatory IMDSv2 session tokens, and conditional TLS 1.3 HTTPS enforcement.
- **Automated DevSecOps CI (`.github/workflows/terraform-ci.yml`):** Runs `terraform fmt`, `terraform validate`, `tflint`, and `Trivy` IaC security scanning on every push and pull request.

## Repository Structure
```text
├── .github/workflows/
│   └── terraform-ci.yml       # Automated formatting, validation, linting & Trivy scan
├── modules/
│   ├── vpc/                   # Reusable multi-AZ VPC, subnets & route tables
│   └── compute-alb/           # Hardened Launch Template, ASG & Application Load Balancer
└── environments/
    ├── dev/                   # Isolated development environment (10.20.0.0/16)
    └── prod/                  # Isolated production environment (10.30.0.0/16)
