#!/bin/sh
set -eu

if [ -z "${VAULT_SECRET_KEY:-}" ] || [ "${VAULT_SECRET_KEY}" = "change-this-local-dev-secret" ]; then
  echo "VAULT_SECRET_KEY must be set to a non-default production value." >&2
  exit 1
fi

exec "$@"
