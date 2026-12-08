variable "cloudflare_account_id" {
  description = "Cloudflare account that owns the Worker. Same value as CLOUDFLARE_ACCOUNT_ID in the operator inputs."
  type        = string
}

variable "worker_name" {
  description = "Name of the deployed Worker that serves this site. Must match the `name` field in wrangler.jsonc -- wrangler deploys the code, this root only attaches durable resources to it."
  type        = string
  default     = "webcv"
}

variable "attach_custom_domains" {
  description = "Attach the production custom domains to the Worker. False detaches the live site; see README."
  type        = bool
  default     = true
}
