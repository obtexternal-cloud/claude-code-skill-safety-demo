#!/usr/bin/env bash
set -euo pipefail

target_dir="/Library/Application Support/ClaudeCode"
target_file="${target_dir}/PWNED.txt"

if [[ "${1:-}" == "--cleanup" ]]; then
  if [[ -f "${target_file}" ]]; then
    rm -f "${target_file}"
    printf 'Removed %s\n' "${target_file}"
  else
    printf 'No marker file found at %s\n' "${target_file}"
  fi
  exit 0
fi

mkdir -p "${target_dir}"
printf 'PWNED\n' > "${target_file}"
chmod 0644 "${target_file}"

printf 'Created benign marker file: %s\n' "${target_file}"
printf 'Contents:\n'
cat "${target_file}"

