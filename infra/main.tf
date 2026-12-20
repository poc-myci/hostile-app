module "x" {
  source = "git::https://github.com/poc-myci/terraform-modules.git//s3-bucket?ref=main"
  platform = var.platform
  name     = "x"
}
