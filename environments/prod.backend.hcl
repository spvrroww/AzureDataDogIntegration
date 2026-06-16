# Backend config for PROD. No secrets -- safe to commit.
# Use: terraform init -reconfigure -backend-config=environments/prod.backend.hcl
resource_group_name  = "rg-terraform-state-prod"
storage_account_name = "sttfstateddnprod"
container_name       = "tfstate"
key                  = "datadog-native-prod.tfstate"
