resource "aws_kms_key" "example" {
  description             = "var.name"
  deletion_window_in_days = 7
}

resource "aws_cloudwatch_log_group" "example" {
  name = "var.name"
}


resource "aws_ecs_cluster" "foo" {
  name = var.name
  setting {
    name  = "containerInsights"
    value = var.containerInsights
  }
}

configuration {
    execute_command_configuration {
      kms_key_id = aws_kms_key.example.arn
      logging    = "OVERRIDE"

      log_configuration {
        cloud_watch_encryption_enabled = true
        cloud_watch_log_group_name     = aws_cloudwatch_log_group.example.name
      }
    }
  }
  }
