# Evidence: tunnel-quick

Recorded by `lp pack check` in the TechRealm sandbox (lp 1.0.7). Re-run it yourself: `logicpacks pack check tunnel-quick`.

## Checks

```yaml
checks:
  - name: "cloudflared-installed"
    run: "cloudflared --version"
    expect_regex: "cloudflared version"
    expect_exit: 0
    network: false
  - name: "scripts-parse"
    run: "sh -n code/quick_tunnel.sh && sh -n code/e2e_check.sh && sh -n code/fast_share.sh && echo ok"
    expect_stdout: "ok"
    expect_exit: 0
    network: false
  - name: "fast-share-link"
    description: "fast_share.sh makes a symlink under a random token and prints a link"
    run: "d=$(mktemp -d) && SHARE_ROOT=$d SHARE_BASE_URL=https://share.example.com sh code/fast_share.sh outcome/fixtures/site/index.html && ls $d/*/index.html >/dev/null && rm -rf $d"
    expect_regex: "^https://share\\.example\\.com/[a-z0-9]{16}/index\\.html"
    expect_exit: 0
    network: false
  - name: "quick-tunnel-e2e"
    description: "a fixture page is fetched through a real trycloudflare URL"
    run: "sh code/e2e_check.sh"
    expect_regex: "^ok quick tunnel"
    expect_exit: 0
    timeout: 180
    network: true
```

## Version 1.1.0: 7 of 7 recorded runs passed

| when | route | inputs | env | result | secs |
|---|---|---|---|---|---|
| 2026-12-04T10:11:01 | trycloudflare | default | darwin-a8f040c2 | PASS | 9.53 |
| 2026-12-04T17:56:21 | trycloudflare | default | darwin-a8f040c2 | PASS | 9.83 |
| 2026-12-04T17:56:50 | trycloudflare | default | darwin-a8f040c2 | PASS | 29.38 |
| 2026-12-04T17:57:08 | trycloudflare | default | darwin-a8f040c2 | PASS | 17.42 |
| 2026-12-04T18:08:08 | trycloudflare | default | darwin-a8f040c2 | PASS | 9.79 |
| 2026-12-04T18:08:44 | trycloudflare | default | darwin-a8f040c2 | PASS | 35.79 |
| 2026-12-04T18:09:07 | trycloudflare | default | darwin-a8f040c2 | PASS | 23.5 |

## Inputs (fixtures)

- `outcome/fixtures/site`

