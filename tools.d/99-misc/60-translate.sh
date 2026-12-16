#!/usr/bin/env bash
# title:    Translate (online)
# desc:     translate-shell - Google/Bing/Yandex backends, zero config
# requires: trans
# install:  (not packaged in Debian 13, see https://github.com/soimort/translate-shell)
# cmd:      trans [src:dst] "text"
# tags:     fun,language,translate,online,google,trans
# doc: |
#   First-choice translator: no API key, no setup, works on any box with
#   internet. Wraps the `trans` CLI from translate-shell.
#
#   This launcher gives you three modes:
#     1. one-shot - type the text, get the translation
#     2. REPL    - leave text empty to drop into `trans -shell`
#     3. brief   - `-b` mode (one-line output, scriptable)
#
#   Useful trans flags (when running directly):
#     trans :fr "hello"               # auto-detect → French
#     trans en:de "good morning"      # English → German
#     trans -b :fr "summary"          # brief output (one line)
#     trans -d :fr "ambiguous"        # dictionary-style output
#     trans -shell                    # interactive REPL
#     trans -e bing :fr "hi"          # use Bing instead of Google
#     trans -R                        # list available targets
#
#   Privacy note: text leaves your machine. For sensitive content use the
#   "Translate (offline)" entry which keeps everything local.
# examples:
#   trans :fr "Hello world"
#   trans en:fr -b "How are you?"
#   echo "Some sentence." | trans :de
#   trans -shell                    # full interactive REPL

run() {
    local src tgt text mode brief
    read -r -p "  Source language [auto]: " src
    read -r -p "  Target language [fr]:   " tgt
    src="${src:-auto}"
    tgt="${tgt:-fr}"

    read -r -p "  Text (empty = open REPL): " text
    if [ -z "$text" ]; then
        # REPL mode - `trans -shell` is interactive.
        if [ "$src" = "auto" ]; then
            run_traced "$(printf 'trans -shell -t %q' "$tgt")"
        else
            run_traced "$(printf 'trans -shell -s %q -t %q' "$src" "$tgt")"
        fi
        return $?
    fi

    read -r -p "  Brief output (one line)? [y/N]: " brief
    [ "${brief,,}" = "y" ] && mode="-b" || mode=""

    local pair
    if [ "$src" = "auto" ]; then
        pair=":${tgt}"
    else
        pair="${src}:${tgt}"
    fi

    if [ -n "$mode" ]; then
        run_traced "$(printf 'trans %s %q %q' "$mode" "$pair" "$text")"
    else
        run_traced "$(printf 'trans %q %q' "$pair" "$text")"
    fi
}
