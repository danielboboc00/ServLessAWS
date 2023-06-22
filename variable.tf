variable "cidr0" {
  default = "0.0.0.0/0"
}

variable "db_password" {
  description = "Master password for the RDS instance"
  type        = string
  sensitive   = true
}
