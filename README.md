Recommended Terraform layout for Aurora

## providers.tf/versions.tf:
AWS provider, region, default tags.

## variables.tf/locals.tf:
DB engine/class/version, instance count/AZs, usernames/passwords (prefer Secrets Manager/SSM), backup/retention toggles, storage encryption flags.

## networking-rds.tf:
DB subnet group from private subnets; dedicated RDS SG allowing DB port only from app/ECS/EC2 SGs.

## kms.tf:
CMK for RDS storage/logs (and for secrets if used).

## rds-params.tf:
Cluster + instance parameter groups; option group if needed.

## rds-cluster.tf:
aws_rds_cluster with engine/version, creds via secret or managed password, backup/deletion protection/final snapshot settings, log exports, subnet group, SGs, KMS key, perf insights.

## rds-instances.tf:
aws_rds_cluster_instance (count/for_each) with instance class, AZ placement, monitoring role, parameter/option group refs.

## secrets.tf:
Secrets Manager/SSM params and (optionally) rotation.

## outputs.tf:
Cluster and reader endpoints, SG ID, subnet group name, secret ARN.
