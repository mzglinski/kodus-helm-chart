#!/usr/bin/env bash
set -euo pipefail
if [ "${RUNNER_DEBUG:-0}" = "1" ]; then set -x; fi

chart_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
repo_root="$(cd "${chart_dir}/.." && pwd)"

cd "${repo_root}"

render() {
  helm template kodus "${chart_dir}" -f "${chart_dir}/ci/lint.yaml" "$@"
}

# shellcheck source=chart/ci/env-assert.sh
source "${chart_dir}/ci/env-assert.sh"

expect_failure() {
  local label="$1"
  local values_file="$2"
  local err_file
  err_file="$(mktemp)"
  if helm template kodus "${chart_dir}" -f "${chart_dir}/ci/lint.yaml" -f "${values_file}" >/dev/null 2>"${err_file}"; then
    echo "${label}: expected helm template to fail" >&2
    cat "${err_file}" >&2
    exit 1
  fi
  if ! grep -Eq 'extraEnv|value or valueFrom|anyOf|Invalid type' "${err_file}"; then
    echo "${label}: failure did not mention extraEnv validation" >&2
    cat "${err_file}" >&2
    exit 1
  fi
  rm -f "${err_file}"
}

manifest="$(render -f "${chart_dir}/ci/extra-env.yaml")"

workloads=(
  "Deployment kodus-api exact"
  "Deployment kodus-worker exact"
  "Deployment kodus-worker-analytics exact"
  "Deployment kodus-webhooks exact"
  "Deployment kodus-web exact"
  "Deployment kodus-mcp-manager exact"
  "Deployment kodus-cron-api exact"
  "Deployment kodus-cron-worker exact"
  "Deployment kodus-cron-worker-analytics exact"
  "Job kodus-migrations- prefix"
  "Job kodus-seeds- prefix"
)

for spec in "${workloads[@]}"; do
  # shellcheck disable=SC2086
  set -- ${spec}
  assert_values "$1" "$2" "$3" ONLY_GLOBAL "value:from-global" "${manifest}"
  assert_values "$1" "$2" "$3" FROM_GLOBAL_SECRET "valueFrom:secretKeyRef:kodus-extra:global-token" "${manifest}"
done

assert_values Deployment kodus-api exact SHARED "value:from-api" "${manifest}"
assert_values Deployment kodus-api exact ONLY_API "value:from-api" "${manifest}"
assert_values Deployment kodus-api exact API_DEVELOPMENT_MODE "value:false,value:true" "${manifest}"
assert_values Deployment kodus-api exact BOOL_FALSE "value:false" "${manifest}"
assert_values Deployment kodus-api exact NUM_ZERO "value:0" "${manifest}"
assert_absent Deployment kodus-api exact ONLY_WORKER "${manifest}"

assert_values Deployment kodus-worker exact SHARED "value:from-global" "${manifest}"
assert_values Deployment kodus-worker exact ONLY_WORKER "value:from-worker" "${manifest}"
assert_values Deployment kodus-worker exact WORKER_SECRET "valueFrom:secretKeyRef:kodus-extra:worker-token" "${manifest}"
assert_absent Deployment kodus-worker exact ONLY_API "${manifest}"

assert_values Deployment kodus-worker-analytics exact ONLY_WORKER_ANALYTICS "value:from-worker-analytics" "${manifest}"
assert_absent Deployment kodus-worker-analytics exact ONLY_WORKER "${manifest}"

assert_values Deployment kodus-webhooks exact EMPTY_STRING "value:" "${manifest}"
assert_absent Deployment kodus-webhooks exact ONLY_API "${manifest}"

assert_values Deployment kodus-web exact ONLY_WEB "value:from-web" "${manifest}"
assert_absent Deployment kodus-web exact ONLY_API "${manifest}"

assert_values Deployment kodus-mcp-manager exact ONLY_MCP "value:from-mcp" "${manifest}"
assert_absent Deployment kodus-mcp-manager exact ONLY_API "${manifest}"
assert_values Deployment kodus-api exact API_JWT_SECRET "valueFrom:secretKeyRef:kodus-secrets:jwt-secret" "${manifest}"
assert_values Deployment kodus-mcp-manager exact API_JWT_SECRET "valueFrom:secretKeyRef:kodus-secrets:jwt-secret" "${manifest}"

assert_values Deployment kodus-cron-api exact ONLY_CRON_API "value:from-cron-api" "${manifest}"
assert_values Deployment kodus-cron-api exact SHARED "value:from-global" "${manifest}"
assert_absent Deployment kodus-cron-api exact ONLY_API "${manifest}"

assert_values Deployment kodus-cron-worker exact ONLY_CRON_WORKER "value:from-cron-worker" "${manifest}"
assert_absent Deployment kodus-cron-worker exact ONLY_WORKER "${manifest}"

assert_values Deployment kodus-cron-worker-analytics exact ONLY_CRON_WORKER_ANALYTICS "value:from-cron-worker-analytics" "${manifest}"
assert_absent Deployment kodus-cron-worker-analytics exact ONLY_WORKER_ANALYTICS "${manifest}"

assert_values Job kodus-migrations- prefix ONLY_MIGRATIONS "value:from-migrations" "${manifest}"
assert_absent Job kodus-migrations- prefix ONLY_API "${manifest}"

assert_values Job kodus-seeds- prefix ONLY_SEEDS "value:from-seeds" "${manifest}"
assert_absent Job kodus-seeds- prefix ONLY_API "${manifest}"

tmp="$(mktemp -d)"
cat > "${tmp}/missing-value.yaml" <<'EOF'
api:
  extraEnv:
    - name: MISSING_VALUE
EOF
cat > "${tmp}/not-a-list.yaml" <<'EOF'
global:
  extraEnv:
    name: NOT_A_LIST
EOF
cat > "${tmp}/missing-name.yaml" <<'EOF'
web:
  extraEnv:
    - value: no-name
EOF
cat > "${tmp}/null-value.yaml" <<'EOF'
api:
  extraEnv:
    - name: NULL_VALUE
      value: null
EOF
expect_failure "missing value" "${tmp}/missing-value.yaml"
expect_failure "not a list" "${tmp}/not-a-list.yaml"
expect_failure "missing name" "${tmp}/missing-name.yaml"
expect_failure "null value" "${tmp}/null-value.yaml"
rm -rf "${tmp}"

echo "extra env wiring ok"
