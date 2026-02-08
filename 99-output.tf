output "db_secret_arn" {
  value = aws_secretsmanager_secret.db_secret.arn
}

output "db_endpoint" {
  value = aws_rds_cluster.taaops_rds_cluster.endpoint
}

output "db_cluster_id" {
  value = aws_rds_cluster_instance.taaops_rds_cluster_instances.*.id
}

output "ec2_instance_profile_name" {
  value = aws_iam_instance_profile.taaops_ec2_instance_profile.name
}

output "ec2_instance_profile_arn" {
  value = aws_iam_instance_profile.taaops_ec2_instance_profile.arn
}

output "ec2_role_name" {
  value = aws_iam_role.taaops_ec2_role.name
}

output "ec2_role_arn" {
  value = aws_iam_role.taaops_ec2_role.arn
}

output "secrets_manager_db_secret_name" {
  value = aws_secretsmanager_secret.db_secret.name
}

output "secrets_manager_db_secret_arn" {
  value = aws_secretsmanager_secret.db_secret.arn
}

output "secrets_manager_db_secret_version_id" {
  value = aws_secretsmanager_secret_version.db_secret_version.version_id
}

output "alb_target_group_arn" {
  value       = aws_lb_target_group.taaops_lb_tg80.arn
  description = "ALB target group ARN."
}

output "cloudwatch_alarms_topic_arn" {
  value       = aws_sns_topic.cloudwatch_alarms.arn
  description = "SNS topic ARN for CloudWatch alarms."
}

output "vpc_id" {
  value       = aws_vpc.taaops_vpc01.id
  description = "VPC ID."
}

output "rds_security_group_name" {
  value       = aws_security_group.taaops_rds_sg.name
  description = "RDS security group name."
}

output "rds_db_instance_id" {
  value       = try(aws_rds_cluster_instance.taaops_rds_cluster_instances[0].id, null)
  description = "First RDS cluster instance ID."
}
