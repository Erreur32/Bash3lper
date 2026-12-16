#!/usr/bin/env bash
# docs-gen.sh - generate Markdown documentation from plugin metadata.
#
# Output:
#   docs/tools/INDEX.md             - top-level table of contents
#   docs/tools/<category>.md        - one page per category
#
# Usage:
#   bash3lper-docs-gen           # regenerate everything
#   source lib/docs-gen.sh; docs_gen_all

# shellcheck source=colors.sh
[ -z "${NOC+x}" ] && { :; }     # we may be sourced standalone

docs_gen_all() {
    local out="${BASH3LPER_ROOT}/docs/tools"
    mkdir -p "$out"
    docs_gen_index > "${out}/INDEX.md"
    while IFS=: read -r id label; do
        docs_gen_category "$id" "$label" > "${out}/${id}.md"
    done < <(plugin_list_categories)
    echo "Wrote $(find "$out" -name '*.md' | wc -l) files under $out"
}

docs_gen_index() {
    cat <<EOF
# Bash3lper - Tool catalog

_Generated automatically from \`tools.d/\`._

| Category | Tools |
|----------|-------|
EOF
    while IFS=: read -r id label; do
        local count
        count=$(plugin_list "$id" | wc -l)
        printf '| [%s](%s.md) | %d |\n' "$label" "$id" "$count"
    done < <(plugin_list_categories)
    echo
    echo "## Quick search"
    echo
    while IFS=: read -r id label; do
        local f
        while IFS= read -r f; do
            plugin_parse "$f"
            printf -- '- **[%s](%s.md#%s)** - %s' \
                "$PLUG_TITLE" "$id" "$(_docs_anchor "$PLUG_TITLE")" "$PLUG_DESC"
            [ -n "$PLUG_TAGS" ] && printf '  _<sub>%s</sub>_' "$PLUG_TAGS"
            echo
        done < <(plugin_list "$id")
    done < <(plugin_list_categories)
}

docs_gen_category() {
    local id="$1" label="$2" f
    cat <<EOF
# ${label^}

[← Back to index](INDEX.md)

EOF
    while IFS= read -r f; do
        plugin_parse "$f"
        # No "installed / not installed" status here: it described the machine
        # that ran the generator, so every commit flipped it. The menu shows
        # the live status; the doc only carries machine-independent facts.
        cat <<EOF
## ${PLUG_TITLE}

> ${PLUG_DESC}

- **Install:** \`${PLUG_INSTALL:-?}\`
- **Requires:** \`${PLUG_REQUIRES:--}\`
- **Tags:** ${PLUG_TAGS:--}
- **Plugin:** \`${f#${BASH3LPER_ROOT}/}\`

EOF
        if [ -n "$PLUG_DOC" ]; then
            echo "**Documentation**"
            echo
            printf '%s' "$PLUG_DOC" | sed 's/^/> /'
            echo
        fi
        if [ -n "$PLUG_EXAMPLES" ]; then
            echo "**Examples**"
            echo
            echo '```bash'
            printf '%s' "$PLUG_EXAMPLES"
            echo '```'
            echo
        fi
        echo "---"
        echo
    done < <(plugin_list "$id")
}

# GitHub-style anchor from a heading.
_docs_anchor() {
    local s="${1,,}"
    s="${s// /-}"
    s="${s//[^a-z0-9-]/}"
    printf '%s' "$s"
}

export -f docs_gen_all docs_gen_index docs_gen_category _docs_anchor
