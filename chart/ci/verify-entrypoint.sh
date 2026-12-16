#!/usr/bin/env bash
set -euo pipefail
if [ "${RUNNER_DEBUG:-0}" = "1" ]; then set -x; fi

# The image entrypoint sizes the Node.js heap from the container memory limit.
# A container `command` replaces the entrypoint, so workloads pass `args` instead.

chart_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

manifest="$(helm template kodus "${chart_dir}" -f "${chart_dir}/ci/lint.yaml" -f "${chart_dir}/ci/extra-env.yaml")"

for component in api worker worker-analytics webhooks mcp-manager cron-api cron-worker cron-worker-analytics migrations seeds; do
  if ! grep -Eq "^ +- name: ${component}$" <<<"${manifest}"; then
    echo "${component}: container not rendered" >&2
    exit 1
  fi
done

if grep -nE '^ +command:' <<<"${manifest}"; then
  echo "containers must use args, not command" >&2
  exit 1
fi

echo "Entrypoint wiring OK"
