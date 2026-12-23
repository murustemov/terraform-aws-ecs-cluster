resource "aws_ecs_cluster" "foo" {
  name = var.name

  setting {
    name  = "containerInsights"
    value = var.containerInsights
  }
}
