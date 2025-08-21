variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-west-2"
}

variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default     = {
    Project = "TaskApp"
    Owner   = "DevOpsTeam"
    Env     = "prod"
  }
}
