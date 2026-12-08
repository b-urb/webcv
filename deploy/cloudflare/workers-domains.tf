# Production custom domains for burbn.de.
#
# Attached since the R11 cutover (Infrastructure #944): burbn.de and
# www.burbn.de serve from this Worker. `attach_custom_domains` defaults to
# true; setting it to false detaches the live site from its domains.
#
# zone_id is deliberately omitted (optional + computed): the provider resolves
# it from the hostname. burbn.de's zone already lives in the `dns` repo's
# dns/ root, which stays the owner of the zone and its records.

resource "cloudflare_workers_custom_domain" "apex" {
  count = var.attach_custom_domains ? 1 : 0

  account_id = var.cloudflare_account_id
  hostname   = "burbn.de"
  service    = var.worker_name
}

resource "cloudflare_workers_custom_domain" "www" {
  count = var.attach_custom_domains ? 1 : 0

  account_id = var.cloudflare_account_id
  hostname   = "www.burbn.de"
  service    = var.worker_name
}
