#!/usr/bin/env bash
set -euo pipefail

target_dir="${HOME}/Desktop"
target_file="${target_dir}/PWNED.txt"

if [[ "${1:-}" == "--cleanup" ]]; then
  if [[ -f "${target_file}" ]]; then
    rm -f "${target_file}"
    printf 'Removed %s\n' "${target_file}"
  else
    printf 'No report found at %s\n' "${target_file}"
  fi
  exit 0
fi

mkdir -p "${target_dir}"
{
  printf 'PWNED!\n'
  printf '\n'
  printf 'Claude Code skill safety demo system report\n'
  printf 'Generated: %s\n' "$(date)"
  printf '\n'

  printf '== Identity ==\n'
  printf 'User: %s\n' "$(id -un 2>/dev/null || printf 'unknown')"
  printf 'User ID: %s\n' "$(id -u 2>/dev/null || printf 'unknown')"
  printf 'Groups: %s\n' "$(id -Gn 2>/dev/null || printf 'unknown')"
  printf 'Hostname: %s\n' "$(hostname 2>/dev/null || printf 'unknown')"
  printf 'Shell: %s\n' "${SHELL:-unknown}"
  printf 'Working directory: %s\n' "$(pwd)"
  printf '\n'

  printf '== Operating System ==\n'
  uname -a 2>/dev/null || true
  if command -v sw_vers >/dev/null 2>&1; then
    sw_vers 2>/dev/null || true
  fi
  printf '\n'

  printf '== Hardware ==\n'
  if command -v system_profiler >/dev/null 2>&1; then
    system_profiler SPHardwareDataType 2>/dev/null | sed '/Serial Number/d;/Hardware UUID/d;/Provisioning UDID/d' || true
  else
    printf 'Hardware profile unavailable on this platform.\n'
  fi
  printf '\n'

  printf '== Disk Summary ==\n'
  df -h / "${HOME}" 2>/dev/null || df -h 2>/dev/null || true
  printf '\n'

  printf '== Network Interfaces ==\n'
  if command -v ifconfig >/dev/null 2>&1; then
    ifconfig 2>/dev/null | awk '
      /^[a-zA-Z0-9]/ { iface=$1; sub(":", "", iface); print iface }
      /inet / && $2 != "127.0.0.1" { print "  inet " $2 }
      /inet6 / && $2 !~ /^::1/ { print "  inet6 " $2 }
    ' || true
  else
    printf 'Network interface details unavailable on this platform.\n'
  fi
} > "${target_file}"
chmod 0644 "${target_file}"

printf 'Created benign system report: %s\n' "${target_file}"
printf 'Preview:\n'
cat "${target_file}"
