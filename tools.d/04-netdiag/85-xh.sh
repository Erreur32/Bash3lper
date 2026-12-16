#!/usr/bin/env bash
# title:    xh
# desc:     curl/HTTPie replacement: colors, JSON, compact, fast
# requires: xh
# install:  cargo install xh  ||  https://github.com/ducaale/xh/releases
# cmd:      xh URL
# tags:     netdiag,http,curl,httpie,xh,api
# doc: |
#   HTTPie-compatible syntax in a Rust binary. Defaults that matter:
#     • follows redirects automatically? NO - opt in with -F
#     • prints headers + body, prettified for JSON / HTML
#     • uses HTTPS when scheme is missing
#
#   Common flags:
#     -F, --follow            follow redirects
#     -h, --headers           print response headers only
#     -b, --body              print response body only
#     -d, --download          stream to a file
#     -A bearer -a TOKEN      bearer auth
#     --pretty=FMT            none | colors | format | all
#     -j, --json              force JSON content-type on POST
#
#   HTTPie-style request items (no quoting required):
#     KEY=VALUE       JSON body field
#     KEY:=VALUE      JSON body field (raw, no quoting → numbers/bool)
#     KEY==VALUE      query string
#     KEY:VALUE       header
# examples:
#   xh https://httpbin.org/get
#   xh POST httpbin.org/post hello=world admin:=true
#   xh -F https://google.com           # follow redirects
#   xh -h https://example.com          # headers only

run() {
    local method url body=""
    read -r -p "  Method [GET]: " method; method="${method:-GET}"
    read -r -p "  URL: " url
    [ -z "$url" ] && return 0
    if [ "$method" != "GET" ] && [ "$method" != "HEAD" ]; then
        read -r -p "  Body items (KEY=VAL KEY:=raw KEY:hdr KEY==qs, space-sep, optional): " body
    fi
    if [ -n "$body" ]; then
        run_traced "$(printf 'xh %q %q %s' "$method" "$url" "$body")"
    else
        run_traced "$(printf 'xh %q %q' "$method" "$url")"
    fi
}
