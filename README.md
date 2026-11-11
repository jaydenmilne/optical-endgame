> **NOTE:** All of the copy in this website is written be a real life human being.
> An LLM was used for scaffolding / boilerplate generation / some formatting.

# Optical Endgame

Public site for opticalengame.jayd.ml

## Deployment

GitHub Actions builds, validates, and deploys the site from `_site/` whenever
changes are pushed to `master`. In **Settings → Pages**, set **Source** to
**GitHub Actions**. Configure `opticalendgame.jayd.ml` as the custom domain in
the same settings page; the repository's `CNAME` file is included in the
deployment artifact but does not configure the domain by itself.
