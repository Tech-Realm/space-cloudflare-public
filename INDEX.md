<!-- lp:generated:start -->
# Cloudflare (public packs): pack index

Space `cloudflare-public` · category infra · visibility public-approved · owner waleed

## cloudflare

### tunnel-quick 1.1.0

Expose a local port on a temporary https://*.trycloudflare.com URL with no account or key, plus the 'fast share' pattern (unguessable path on a static server behind a named tunnel).

Goal: A local service or file is reachable over HTTPS from anywhere within a minute, and the link stops working when you stop sharing.

- path: `tunnel-quick/`
- keys: none
- tools: cloudflared, curl, python3, dig
- tested with: claude-opus-5-5
- checks: L2 test-verified · 4/4 via trycloudflare · reliability 7/7
<!-- lp:generated:end -->
