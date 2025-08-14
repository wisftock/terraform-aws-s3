variable "bucket_name" {
  description = "Name of the S3 bucket"
  type        = string
}

variable "enviroment" {
  description = "Variable for enviroment (dev, qa, prod)"
  type        = string
  default     = "dev"
}

variable "versioning_enabled" {
  description = "Variable for versioning"
  type        = bool
  default     = true
}

variable "enable_encryption" {
  description = "Variable for encryption SSE-S3 or KMS"
  type        = bool
  default     = true
}

variable "kms_key_arn" {
  description = "Variable for KMS key ARN"
  type        = string
  default     = null
}

variable "block_public_access" {
  description = "Variable for block public access"
  type        = bool
  default     = false
}

variable "lifecycle_rules" {
  description = "Variable for lifecycle rules"
  type = list(object({
    id      = string
    enabled = bool
    prefix  = string
    tags    = map(string)

    transition = optional(list(object({
      days          = number
      storage_class = string
    })), [])

    expiration = optional(object({
      days = number
    }), null)

    noncurrent_version_expiration = optional(object({
      days = number
    }), null)
  }))
  default = []
}

variable "enable_logging" {
  description = "Variable for logging"
  type        = bool
  default     = true
}

variable "logging_bucket" {
  description = "Variable for logging target bucket"
  type        = string
  default     = null
}

variable "logging_prefix" {
  description = "Variable for logging target prefix"
  type        = string
  default     = null
}

variable "tags" {
  description = "Variable for tags"
  type        = map(string)
  default     = {}
}













