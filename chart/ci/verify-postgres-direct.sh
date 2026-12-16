#!/usr/bin/env bash
# Checks the direct PostgreSQL connection, session timeouts, and BYOK private
# host allowance reach the workloads that read them, and nothing else.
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

pg_workloads=(
  "Deployment kodus-api exact"
  "Deployment kodus-worker exact"
  "Deployment kodus-worker-analytics exact"
  "Deployment kodus-webhooks exact"
  "Job kodus-migrations- prefix"
  "Job kodus-seeds- prefix"
)
llm_workloads=(
  "Deployment kodus-api exact"
  "Deployment kodus-worker exact"
  "Deployment kodus-worker-analytics exact"
)
new_vars=(
  DATABASE_DIRECT_URL
  API_PG_DB_DIRECT_HOST
  API_PG_DB_DIRECT_PORT
  DB_STATEMENT_TIMEOUT_MS
  DB_IDLE_IN_TRANSACTION_TIMEOUT_MS
  API_ALLOWED_PRIVATE_HOSTS
)

# Defaults: nothing new is emitted, so the app keeps its own defaults.
manifest="$(render --set workerAnalytics.enabled=true)"
assert_values Deployment kodus-mcp-manager exact API_PG_DB_HOST "value:postgres-pooler-rw" "${manifest}"
assert_values Deployment kodus-mcp-manager exact API_DATABASE_DISABLE_SSL "value:true" "${manifest}"
for spec in "${pg_workloads[@]}" "Deployment kodus-mcp-manager exact"; do
  # shellcheck disable=SC2086
  set -- ${spec}
  for var in "${new_vars[@]}"; do
    assert_absent "$1" "$2" "$3" "${var}" "${manifest}"
  done
done

manifest="$(render \
  --set workerAnalytics.enabled=true \
  --set externalPostgresql.directHost=postgres-rw \
  --set externalPostgresql.directUri=postgres://kodus:pw@postgres-rw:5432/kodus_db \
  --set externalPostgresql.statementTimeoutMs=0 \
  --set externalPostgresql.idleInTransactionTimeoutMs=120000 \
  --set 'llm.allowedPrivateHosts=llm.internal:4000\,10.0.0.0/8')"

for spec in "${pg_workloads[@]}"; do
  # shellcheck disable=SC2086
  set -- ${spec}
  assert_values "$1" "$2" "$3" API_PG_DB_HOST "value:postgres-pooler-rw" "${manifest}"
  assert_values "$1" "$2" "$3" API_PG_DB_DIRECT_HOST "value:postgres-rw" "${manifest}"
  assert_values "$1" "$2" "$3" API_PG_DB_DIRECT_PORT "value:5432" "${manifest}"
  assert_values "$1" "$2" "$3" DATABASE_DIRECT_URL "valueFrom:secretKeyRef:kodus-secrets:pg-direct-uri" "${manifest}"
  assert_values "$1" "$2" "$3" DB_STATEMENT_TIMEOUT_MS "value:0" "${manifest}"
  assert_values "$1" "$2" "$3" DB_IDLE_IN_TRANSACTION_TIMEOUT_MS "value:120000" "${manifest}"
done

for spec in "${llm_workloads[@]}"; do
  # shellcheck disable=SC2086
  set -- ${spec}
  assert_values "$1" "$2" "$3" API_ALLOWED_PRIVATE_HOSTS "value:llm.internal:4000,10.0.0.0/8" "${manifest}"
done
assert_absent Deployment kodus-webhooks exact API_ALLOWED_PRIVATE_HOSTS "${manifest}"

# mcp-manager reads no direct-connection setting: it gets the direct host as its only host.
for var in "${new_vars[@]}"; do
  assert_absent Deployment kodus-mcp-manager exact "${var}" "${manifest}"
done
assert_values Deployment kodus-mcp-manager exact API_PG_DB_HOST "value:postgres-rw" "${manifest}"
assert_values Deployment kodus-mcp-manager exact API_PG_DB_PORT "value:5432" "${manifest}"

if ! grep -q '^  pg-direct-uri: "postgres://kodus:pw@postgres-rw:5432/kodus_db"$' <<<"${manifest}"; then
  echo "app Secret: expected pg-direct-uri from externalPostgresql.directUri" >&2
  exit 1
fi

# A pooler's port must not leak into the direct port.
manifest="$(render --set externalPostgresql.port=6432 --set externalPostgresql.directHost=postgres-rw)"
assert_values Deployment kodus-api exact API_PG_DB_PORT "value:6432" "${manifest}"
assert_values Deployment kodus-api exact API_PG_DB_DIRECT_PORT "value:5432" "${manifest}"
assert_values Deployment kodus-mcp-manager exact API_PG_DB_HOST "value:postgres-rw" "${manifest}"
assert_values Deployment kodus-mcp-manager exact API_PG_DB_PORT "value:5432" "${manifest}"
manifest="$(render --set externalPostgresql.port=6432)"
assert_values Deployment kodus-mcp-manager exact API_PG_DB_PORT "value:6432" "${manifest}"

for bad in "externalPostgresql.statementTimeoutMs=30s" "externalPostgresql.directPort=0"; do
  if render --set "${bad}" >/dev/null 2>&1; then
    echo "${bad}: expected helm template to fail schema validation" >&2
    exit 1
  fi
done

echo "postgres direct connection wiring ok"
