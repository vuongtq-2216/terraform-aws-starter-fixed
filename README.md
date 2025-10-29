# Terraform AWS multi-env starter (dev/stg/prod)

Multi-env layout with modules and a bootstrap remote-state.
Compatible with Terraform >= 1.13 and AWS provider ~> 6.0.

## Quickstart
1) Bootstrap state backend:
```
cd modules/bootstrap
terraform init
terraform apply -var 'name_prefix=tf-vuong-20251027-1430'
```
Take outputs `state_bucket` and `lock_table`.

lock_table = "tf-vuong-20251027-1430-tf-locks"
state_bucket = "tf-vuong-20251027-1430-tfstate"

2) Put them into `environments/*/backend.tf`.

3) Deploy dev:
```
cd ../../environments/dev
terraform init -upgrade
terraform apply
```
