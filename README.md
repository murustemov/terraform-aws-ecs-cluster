# terraform-aws-ecs-cluster

#### Please paste below code

```
module "ecs-cluster" {
  source  = "murustemov/ecs-cluster/aws"
  version = "0.0.1"
}
```

#### Please run the following commands

```
terraform init
terraform apply -auto-approve