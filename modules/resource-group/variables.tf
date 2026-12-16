variable "project_name" {
  description = "Lowercase alphanumeric project identifier (up to 10 characters)."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]{1,10}$", var.project_name))
    error_message = "project_name must be 1-10 lowercase alphanumeric characters."
  }
}

variable "environment" {
  description = "Deployment environment."
  type        = string

  validation {
    condition     = contains(["dev", "prd"], var.environment)
    error_message = "environment must be either dev or prd."
  }
}

variable "location" {
  description = "Azure region for the resource group."
  type        = string
}

variable "tags" {
  description = "Additional resource tags. Project and environment tags are always applied."
  type        = map(string)
  default     = {}
}
