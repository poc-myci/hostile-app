module "x" {
  source = "git::https://github.com/somebody-else/terraform-modules.git//s3-bucket?ref=v1.0.0"
  platform = var.platform
  name     = "x"
}
