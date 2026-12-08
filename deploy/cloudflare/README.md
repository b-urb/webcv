# Cloudflare resources for burbn.de

OpenTofu root for the durable Cloudflare resources behind this site. Added by
backlog task S10 after the R2–R6 work built the Cloudflare estate with ad hoc
API calls and `wrangler`, leaving nothing re-appliable.

There is no D1 database here: the site is a static Next.js export (`./out`)
deployed as Workers static assets with no Worker script and no bindings, so
nothing at request time depends on Directus. Content changes reach the site by
a rebuild, which a Directus Flow triggers. The equivalent root in
`website-jb-v2` does own a D1 database, for that site's contact-form queue.

## Why this sits inside `deploy/`

`deploy/` is this repo's one deployment folder. It used to also hold the
infrastructure-as-code project that deployed the site to Kubernetes; the site serves from Cloudflare
now, so that path was removed (Infrastructure task #3006) and `deploy/` holds
only this root.

## What lives where

Three places own different parts on purpose. Getting this wrong causes two
controllers to fight over one resource, so check here before adding anything.

| Thing | Owned by | Why |
|---|---|---|
| Zone, DNS records | `dns` repo, `dns/` root (`just dns plan`) | One zone serves more than this site; records are not per-site |
| Workers custom domains | **this root** | Durable, per-site, and outlive any single deploy |
| Worker code and assets | `wrangler deploy` from CI (`.github/workflows/deploy-cloudflare.yml`) | A build artifact. In state it would diff on every asset change |
| Worker secrets | `wrangler secret put` | `cloudflare_workers_secret` writes the plaintext value into state, and this state lives in S3 |

## Usage

```
export CLOUDFLARE_API_TOKEN=...      # never committed; from the operator inputs
export TF_VAR_cloudflare_account_id=...

tofu init
tofu plan
```

The S3 backend uses the same bucket as the `dns` repo's `dns/` root, so it needs
valid AWS credentials (`aws login`) as well as the Cloudflare token.

## Custom domains are declared but switched off

`attach_custom_domains` defaults to `false`, so a plan today proposes nothing.
burbn.de still serves from the Hetzner deployment. Backlog task R11 owns the
cutover: it flips this flag with the operator's go-ahead and applies, which
moves the domain to this Worker and replaces the Hetzner A records.
