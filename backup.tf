
# Backup vault in Sydney
resource "aws_backup_vault" "lab4_sydney" {
  name = "lab4-backup-vault-sydney"

  tags = {
    Project   = "AWS-Lab4"
    ManagedBy = "Terraform"
    owner     = "awais"
    env       = "lab"
  }
}

# IAM role assumed by AWS Backup
resource "aws_iam_role" "lab4_backup" {
  name = "lab4-aws-backup-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "backup.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })

  tags = {
    Project   = "AWS-Lab4"
    ManagedBy = "Terraform"
    owner     = "awais"
    env       = "lab"
  }
}

# Permissions for AWS Backup
resource "aws_iam_role_policy_attachment" "backup_permissions" {
  role       = aws_iam_role.lab4_backup.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSBackupServiceRolePolicyForBackup"
}

resource "aws_iam_role_policy_attachment" "restore_permissions" {
  role       = aws_iam_role.lab4_backup.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSBackupServiceRolePolicyForRestores"
}

# Daily backup plan with 7-day retention
resource "aws_backup_plan" "lab4_daily" {
  name = "lab4-daily-backup-plan"

  rule {
    rule_name         = "daily-backup"
    target_vault_name = aws_backup_vault.lab4_sydney.name
    schedule          = "cron(0 17 * * ? *)"

    start_window      = 60
    completion_window = 180

    lifecycle {
      delete_after = 7
    }
  }

  tags = {
    Project   = "AWS-Lab4"
    ManagedBy = "Terraform"
    owner     = "awais"
    env       = "lab"
  }
}

# Select resources tagged Backup=daily
resource "aws_backup_selection" "lab4_daily" {
  name         = "lab4-daily-tag-selection"
  plan_id      = aws_backup_plan.lab4_daily.id
  iam_role_arn = aws_iam_role.lab4_backup.arn

  selection_tag {
    type  = "STRINGEQUALS"
    key   = "Backup"
    value = "daily"
  }

  depends_on = [
    aws_iam_role_policy_attachment.backup_permissions,
    aws_iam_role_policy_attachment.restore_permissions
  ]
}
