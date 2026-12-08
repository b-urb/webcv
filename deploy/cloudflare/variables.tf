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
  description = "Whether to attach the production custom domains to the Worker. True since the R11 cutover (Infrastructure #944), and the state holds both domains: setting it to false detaches the live site from its domains."
  type        = bool
  default     = true
}
