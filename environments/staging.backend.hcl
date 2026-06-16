# Backend config for STAGING. No secrets -- safe to commit.
# Use: terraform init -reconfigure -backend-config=environments/staging.backend.hcl
resource_group_name  = "rg-terraform-state-staging"
storage_account_name = "sttfstateddnstaging"
container_name       = "tfstate"
key                  = "datadog-native-staging.tfstate"
