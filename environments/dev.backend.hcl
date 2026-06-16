# Backend config for DEV. No secrets -- safe to commit.
# Use: terraform init -reconfigure -backend-config=environments/dev.backend.hcl
resource_group_name  = "rg-terraform-state-dev"
storage_account_name = "sttfstateddndev"
container_name       = "tfstate"
key                  = "datadog-native-dev.tfstate"
