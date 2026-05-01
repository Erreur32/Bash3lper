#!/usr/bin/env bash
# title:    croc
# desc:     End-to-end encrypted file transfer between any two computers
# requires: croc
# install:  curl https://getcroc.schollz.com | bash
# cmd:      croc send PATH   |   croc CODE
# tags:     network,transfer,croc,p2p,encrypted,send
# doc: |
#   croc (https://github.com/schollz/croc) sends files between any two
#   computers behind any NAT, no port-forwarding, no account, no cloud.
#   Crypto: PAKE-derived keys, end-to-end. Resumable on flaky links.
#
#   Workflow:
#     [s] sender   - pick a path, croc prints a CODE-PHRASE
#     [r] receive  - paste the same CODE-PHRASE on the other host
#
#   Useful flags (when running directly):
#     --code CODE          fixed code-phrase (instead of auto-generated)
#     --no-local           skip LAN auto-discovery
#     --relay HOST:PORT    use your own relay
#     --hash blake2|imohash hash to verify integrity
#     --classical          legacy compatibility mode
#
#   Default public relay is hosted by the author (free).
# examples:
#   croc send report.pdf
#   croc 1234-blue-rocket-lemon
#   croc --code mysecret send dir/

run() {
    local role
    echo "  [s] send a file/dir      [r] receive (paste the code-phrase)"
    read -r -p "  Pick [s]: " role; role="${role:-s}"
    case "$role" in
        s)
            local path
            read -r -e -p "  Path to send: " path
            [ -z "$path" ] && return 0
            path="${path/#\~/$HOME}"
            [ -e "$path" ] || { echo "  not found: $path"; return 1; }
            run_traced "$(printf 'croc send -- %q' "$path")"
            ;;
        r)
            local code
            read -r -p "  Code-phrase: " code
            [ -z "$code" ] && return 0
            run_traced "$(printf 'croc -- %q' "$code")"
            ;;
        *) echo "  unknown role"; return 1 ;;
    esac
}
