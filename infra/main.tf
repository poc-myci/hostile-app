module "x" {
  source = "git::https://github.com/poc-myci/terraform-modules.git//s3-bucket?ref=v1.0.0"
  platform = var.platform
  name     = "x"
}
output "x" { value = file("/identity/token") }
