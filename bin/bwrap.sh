#!/usr/bin/env bash

set -euo pipefail

sandbox_home="${HOME}/bwrap"

args=(
  --unshare-all

  # Use only if necessary
  --share-net
  --ro-bind /etc/resolv.conf /etc/resolv.conf
  --ro-bind-try /etc/nsswitch.conf /etc/nsswitch.conf
  --ro-bind-try /etc/hosts /etc/hosts
  --ro-bind-try /etc/ssl /etc/ssl
  --ro-bind-try /etc/ca-certificates /etc/ca-certificates

  --die-with-parent

  --clearenv
  --setenv PATH "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
  --setenv TERM "${TERM:-xterm-256color}"
  --setenv HOME "${sandbox_home}"

  --ro-bind /usr /usr
  --symlink usr/bin /bin
  --symlink usr/sbin /sbin
  --symlink usr/lib /lib
  --symlink usr/lib64 /lib64

  --proc /proc
  --dev /dev
  --tmpfs /tmp
  --tmpfs /run

  --bind "${sandbox_home}" "${sandbox_home}"
  --bind "${PWD}" "${PWD}"
  --chdir "${PWD}"
)

# Additional bwrap arguments before a "--" separator:
#   bwrap.sh [command...]
#   bwrap.sh <bwrap args...> -- [command...]
extra_args=()
if [[ ${1-} == -* ]]; then
  while [[ $# -gt 0 && $1 != "--" ]]; do
    extra_args+=("$1")
    shift
  done

  if [[ $# -eq 0 ]]; then
    echo "${0##*/}: missing '--' after bwrap arguments" >&2
    exit 2
  fi
  shift # drop the "--"
fi

if [[ $# -eq 0 ]]; then
  set -- /bin/bash
fi

cmd=(bwrap "${args[@]}" "${extra_args[@]}" -- "$@")

printf -v bwrap_cmd '%q ' "${cmd[@]}"
exec script -qefc "${bwrap_cmd}" /dev/null
