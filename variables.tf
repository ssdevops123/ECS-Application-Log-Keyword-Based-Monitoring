variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-west-2"
}

variable "environment" {
  description = "Environment name"
  type        = string
 # default     = "dev"
}

variable "app_name" {
  description = "Application name"
  type        = string
 # default     = "hello-india"
}



# ECS services with metric thresholds
variable "ecs_services" {
  type = list(object({
    cluster_name     = string
    service_name     = string
    cpu_threshold    = number
    memory_threshold = optional(number)
    disk_threshold   = optional(number) # optional, can be 0 or null if not used
    custom_metrics   = optional(map(number)) # key = metric name, value = threshold
  }))
}
# SNS topic ARN for alarm actions
variable "alarm_sns_arn" {
  description = "SNS topic ARN for ECS alarms"
  type        = string
  default     = ""
}
# SNS email recipients/subscriptions
variable "alert_emails" {
  type    = list(string)
  default = []
}


# ECS log groups to monitor errors
variable "ecs_log_group_name" {
  description = "CloudWatch Log Group Name for ECS task"
  type        = string
} 

 

variable "log_patterns" {
  description = "Map of log keyword → filter pattern"
  type = map(string)
  default = {
    errors = "\"ERROR\""
  warnings = "\"WARN\""
   failed   = "\"info\""
  }
}