#!/usr/bin/env bash
# title:    Translate (offline)
# desc:     argos-translate - local neural translation, 100% offline
# requires: bash
# install:  python3 -m venv ~/.venvs/argos && source ~/.venvs/argos/bin/activate && pip install argostranslate
# tags:     fun,language,translate,offline,local,argos,privacy
# doc: |
#   Privacy-first translator: nothing leaves your machine. Uses argos-translate
#   (neural MT models, ~80-200 MB per language pair). Models are downloaded
#   once via `argospm` then run locally.
#
#   Where this tool looks for argos-translate (in order):
#     1. argos-translate on $PATH                       (system pip install)
#     2. ~/.venvs/argos/bin/argos-translate             (recommended venv)
#     3. $BASH3LPER_ARGOS_BIN                           (override)
#
#   First-time setup (Debian - pick ONE):
#     # Option A - venv (recommended, no system breakage)
#     apt install python3-venv python3-pip
#     python3 -m venv ~/.venvs/argos
#     source ~/.venvs/argos/bin/activate
#     pip install argostranslate
#     # Option B - system-wide (Debian 12+ requires the override)
#     pip install argostranslate --break-system-packages
#
#   Install language pairs (one-time, with internet):
#     argospm update
#     argospm install translate-en_fr translate-fr_en
#     argospm list                       # show installed pairs
#     argospm search                     # show available pairs
#
#   Once a pair is installed, this entry runs fully offline.
# examples:
#   argos-translate --from-lang en --to-lang fr "Hello world"
#   echo "Bonjour" | argos-translate --from-lang fr --to-lang en
#   argospm install translate-en_de        # add a pair

# Resolve the argos-translate binary across common install layouts.
_argos_resolve_bin() {
    if [ -n "${BASH3LPER_ARGOS_BIN-}" ] && [ -x "$BASH3LPER_ARGOS_BIN" ]; then
        echo "$BASH3LPER_ARGOS_BIN"; return 0
    fi
    if command -v argos-translate >/dev/null 2>&1; then
        command -v argos-translate; return 0
    fi
    if [ -x "$HOME/.venvs/argos/bin/argos-translate" ]; then
        echo "$HOME/.venvs/argos/bin/argos-translate"; return 0
    fi
    return 1
}

# Resolve the argospm binary the same way (used to list installed pairs).
_argospm_resolve_bin() {
    if command -v argospm >/dev/null 2>&1; then
        command -v argospm; return 0
    fi
    if [ -x "$HOME/.venvs/argos/bin/argospm" ]; then
        echo "$HOME/.venvs/argos/bin/argospm"; return 0
    fi
    return 1
}

run() {
    local argos pm src tgt text
    if ! argos=$(_argos_resolve_bin); then
        echo "  argos-translate not found."
        echo "  Setup (recommended venv path):"
        echo "    apt install python3-venv python3-pip"
        echo "    python3 -m venv ~/.venvs/argos"
        echo "    source ~/.venvs/argos/bin/activate"
        echo "    pip install argostranslate"
        echo "  Then come back here, or set BASH3LPER_ARGOS_BIN=/path/to/argos-translate"
        return 1
    fi
    echo "  Using: $argos"

    if pm=$(_argospm_resolve_bin); then
        local pairs
        pairs=$("$pm" list 2>/dev/null | sed -n 's/^translate-\([a-z]\{2\}\)_\([a-z]\{2\}\).*/\1 → \2/p' | paste -sd ', ')
        if [ -n "$pairs" ]; then
            echo "  Installed pairs: $pairs"
        else
            echo "  No language pair installed yet. Add one with:"
            echo "    $pm update && $pm install translate-en_fr translate-fr_en"
        fi
    fi

    read -r -p "  Source language code [en]: " src
    read -r -p "  Target language code [fr]: " tgt
    src="${src:-en}"; tgt="${tgt:-fr}"

    read -r -p "  Text (empty = read from stdin until EOF): " text
    if [ -z "$text" ]; then
        echo "  Reading stdin - finish with Ctrl-D:"
        text=$(cat)
        [ -z "$text" ] && return 0
    fi

    # Pass text as positional argument - works across argos-translate versions.
    # `printf %q` handles spaces, quotes and newlines safely for `eval`.
    run_traced "$(printf '%q --from-lang %q --to-lang %q -- %q' \
        "$argos" "$src" "$tgt" "$text")"
}
