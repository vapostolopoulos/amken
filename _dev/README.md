# Local shop preview

Runs the site locally against the eshop backend.

## Start

From the repo root:

```sh
python3 -I _dev/site_server.py
```

It serves the site on http://localhost:8000, answering missing pages with `404.html` like GitHub Pages. Run the eshop
backend on port 8080, allowing CORS from `http://localhost:8000`.

- Shop: http://localhost:8000/shop/
- Admin: http://localhost:8000/shop/admin/

Use `localhost`, not `127.0.0.1`. The shop only calls the local API from `localhost`, and the backend only allows
that origin.

**Note:** the `_` prefix keeps this folder off the live site, because GitHub Pages (Jekyll) skips folders starting
with `_`.

## Staging

`_dev/deploy-staging.sh` uploads the committed `HEAD` to https://staging.amken.net, which calls the staging API
(`https://staging-api.amken.net`, Stripe test mode). Server setup is in eshop's `docs/DEPLOYMENT.md`.
