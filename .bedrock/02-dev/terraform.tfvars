
#Create Switches for Lumerin Marketplace and Indexer / proxy-router-ui  

create_marketplace_s3cf      = false

########################################
# Monitoring Configuration
########################################
monitoring = {
  create                    = false
  create_alarms             = false
  create_dashboards         = false
  create_synthetics_canary  = false  # Canary only in production
  notifications_enabled     = false  # Disabled to reduce noise in dev
  dev_alerts_topic_name     = "titanio-dev-dev-alerts"
  devops_alerts_topic_name  = "titanio-dev-dev-alerts"
  dashboard_period          = 300
}

# DEV environment - lowest frequency and longest tolerance
monitoring_schedule = {
  synthetics_canary_rate_minutes = 60  # If canary enabled, run every 60 min
  unhealthy_alarm_period_minutes = 60  # How long to tolerate "bad" before alarm triggers
}

# DEV environment - relaxed thresholds
alarm_thresholds = {
  cloudfront_5xx_threshold = 5
  cloudfront_4xx_threshold = 10
}

########################################
# Shared Contract Addresses
########################################
# Note: ethereum_rpc_url is defined in secret.auto.tfvars (contains API key)
# Contract addresses for the environment
# DEV uses Arbitrum Sepolia testnet, STG/LMN use Arbitrum mainnet
clone_factory_address   = "0x998135c509b64083cd27ed976c1bcda35ab7a40b"
hashrate_oracle_address = "0x6f736186d2c93913721e2570c283dff2a08575e9" 
futures_address         = "0xec76867e96d942282fc7aafe3f778de34d41a311" 
multicall_address       = "0xcA11bde05977b3631167028862bE2a173976CA11"

########################################
# Account metadata
########################################
provider_profile  = "titanio-dev"  # Local account profile ... should match account_shortname..kept separate for future ci/cd
account_shortname = "titanio-dev"  # shortname account code 7 digit + 3 digit eg: titanio-mst, titanio-inf, or rhodium-prd
account_number    = "434960487817" # 12 digit account number 
account_lifecycle = "dev"          # [sbx, dev, stg, prd] -used for NACL and other reference
default_region    = "us-east-1"
region_shortname  = "use1"

########################################
# Environment Specific Variables
#######################################
vpc_index            = 1
devops_keypair       = "bedrock-titanio-dev-use1"
titanio_net_edge_vpn = "172.18.16.0/20"
protect_environment  = false
ecs_task_role_arn    = "arn:aws:iam::434960487817:role/ecsTaskExecutionRole" # "arn:aws:iam::330280307271:role/services/bedrock-cicd-lmntkndstui" #

# Default tag values common across all resources in this account.
# Values can be overridden when configuring a resource or module.
default_tags = {
  ServiceOffering = "Cloud Foundation"
  Department      = "DevOps"
  Environment     = "dev"
  Owner           = "aws-titanio-dev@titan.io" #AWS Account Email Address 092029861612 | aws-sandbox@titan.io | OrganizationAccountAccessRole 
  Scope           = "Global"
  CostCenter      = null
  Compliance      = null
  Classification  = null
  Repository      = "https://github.com/Lumerin-protocol/spot-marketplace.git//bedrock/02-dev"
  ManagedBy       = "Terraform"
}

# Default Tags for Cloud Foundation resources
foundation_tags = {
  Name          = null
  Capability    = null
  Application   = "Lumerin Spot Marketplace - DEV"
  LifecycleDate = null
}