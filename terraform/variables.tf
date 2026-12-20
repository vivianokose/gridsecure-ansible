variable "region" {
  description = "AWS region for the lab"
  type        = string
  default     = "us-east-1"
}

variable "instance_count" {
  description = "How many web servers to create"
  type        = number
  default     = 2
}

variable "public_key_path" {
  description = "Path to the public half of the lab SSH key"
  type        = string
  default     = "~/.ssh/gridsecure_ed25519.pub"
}

variable "my_ip_cidr" {
  description = "Your public IP as a /32, the only address allowed to reach the servers"
  type        = string

  validation {
    condition     = can(cidrhost(var.my_ip_cidr, 0))
    error_message = "my_ip_cidr must be a CIDR like 203.0.113.7/32."
  }
}
