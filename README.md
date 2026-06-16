# Datadog → Azure (Native `Microsoft.Datadog/monitors`)

Terraform for the **Azure-native** Datadog integration. Creates a
`Microsoft.Datadog/monitors` resource that authenticates to Azure with a
**system-assigned managed identity** — no client secret to manage or rotate.
Datadog billing flows through your Azure invoice. Tag rules control which
resources emit metrics and logs.

## Structure

```
.
├── providers.tf            # azurerm provider + version + remote-state backend
├── main.tf                 # Calls the native-monitor module
├── variables.tf
├── outputs.tf
├── .tflint.hcl             # TFLint config (azurerm ruleset)
├── azure-pipelines.yml     # Validate -> Plan -> Apply per env (approval-gated)
├── pipelines/
│   └── terraform-stages.yml
├── modules/
│   └── datadog-native-monitor/   # monitor + tag rule + managed identity + RP reg
└── environments/           # Non-secret per-env config consumed by the pipeline
    ├── dev.tfvars
    ├── dev.backend.hcl      # per-env backend config for local `init`
    ├── staging.tfvars
    ├── staging.backend.hcl
    ├── prod.tfvars
    └── prod.backend.hcl
```

# AzureDataDogIntegration
