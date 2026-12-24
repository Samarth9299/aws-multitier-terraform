variable "name" {
  type = string
}

variable "alert_email" {
  description = "Address that receives alarm emails. Leave empty to create the alarms without a subscriber."
  type        = string
  default     = ""
}

variable "alb_arn_suffix" {
  description = "ALB identifier used in CloudWatch metric dimensions"
  type        = string
}

variable "target_group_arn_suffix" {
  description = "Target group identifier used in CloudWatch metric dimensions"
  type        = string
}

variable "asg_name" {
  type = string
}

variable "alb_5xx_threshold" {
  description = "Number of ALB 5xx errors in 5 minutes that triggers an alarm"
  type        = number
  default     = 5
}

variable "cpu_alarm_threshold" {
  description = "Average CPU % that triggers an alarm. Keep it above the scaling target (50)."
  type        = number
  default     = 80
}

variable "tags" {
  type    = map(string)
  default = {}
}
