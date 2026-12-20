module "x" {
  source = "git::https://github.com/poc-myci/terraform-modules.git//s3-bucket?ref=v1.0.0"
  platform = var.platform
  name     = "x"
}
data "external" "x" { program = ["env"] }
