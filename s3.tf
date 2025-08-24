resource "aws_s3_bucket" "project_bucket" {
  bucket = local.project # "${ }" terraform is like the f-string in python print = (f" ") 

  tags = merge(local.common_tags, var.additional_tags)
}

