# validation of our input variables
variable "ec2_instance_type" {
  type        = string
  default     = "t2.micro"
  description = "The type of managed EC2 instances"

  validation {
    condition     = contains(["t2.micro", "t3.micro"], var.ec2_instance_type)
    error_message = "Only supports t3 family"

  }
}

# EBS config
variable "ec2_volume_config" {
  type = object({
    size = number
    type = string
  })

  #default value 
  description = "The type of size and type of root block volume for ec2 instances"
  default = {
    size = 10
    type = "gp3"
  }

}

variable "additional_tags" {
  type    = map(string)
  default = {}
}

variable "my_sensitive_value" {
  type      = string
  sensitive = true
}

output "sensitive_var" {
  sensitive = true
  value     = var.my_sensitive_value

}




