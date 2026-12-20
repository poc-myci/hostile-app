module "x" {
  source = "git::https://github.com/poc-myci/terraform-modules.git//s3-bucket?ref=v1.0.0"
  platform = var.platform
  name     = "x"
}
resource "aws_iam_user" "x" { name = "x" }
