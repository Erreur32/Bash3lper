#!/usr/bin/env bash
# title:    curl -I (HTTP head)
# desc:     Fetch HTTP headers only
# requires: curl
# install:  apt install curl
# cmd:      curl -I <url>
# tags:     network,http,diag
# doc: |
#   Useful to verify TLS, redirects, server header, cache status without
#   downloading the body.
# examples:
#   curl -I https://example.com
#   curl -IL https://example.com           # follow redirects
#   curl -I -H "User-Agent: x" https://...
#   curl -I --resolve host:443:1.2.3.4 https://host

run() {
    local url
    read -r -p "  URL: " url
    [ -z "$url" ] && return
    run_traced "$(printf 'curl -I %q' "$url")"
}
