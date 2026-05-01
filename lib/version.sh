#!/usr/bin/env bash
# version.sh - single source of truth for the project version.
#
# Reads the VERSION file at the project root and exports BASH3LPER_VERSION.
# Other scripts must source this file (or rely on the entrypoint sourcing it)
# instead of hardcoding a version string.

_bash3lper_version_lib_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
_bash3lper_version_root="$(cd "${_bash3lper_version_lib_dir}/.." && pwd)"
_bash3lper_version_file="${BASH3LPER_VERSION_FILE:-${_bash3lper_version_root}/VERSION}"

if [ -r "$_bash3lper_version_file" ]; then
    BASH3LPER_VERSION="$(head -n1 "$_bash3lper_version_file" | tr -d '[:space:]')"
else
    BASH3LPER_VERSION="0.0.0-unknown"
fi

export BASH3LPER_VERSION
unset _bash3lper_version_lib_dir _bash3lper_version_root _bash3lper_version_file
