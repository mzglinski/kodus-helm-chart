# Helpers for asserting container env in rendered manifests. Source this file.

# Print every value for env NAME inside the document whose metadata.name matches.
# kind is Deployment or Job. name_match is "exact" or "prefix".
# Literal values print as value:<text> (quotes removed). valueFrom prints
# valueFrom:<secretKeyRef|configMapKeyRef>:<name>:<key>.
env_records() {
  local kind="$1"
  local resource_name="$2"
  local name_match="$3"
  local env_name="$4"
  local manifest="$5"
  printf '%s\n' "${manifest}" | awk \
    -v kind="${kind}" \
    -v resource_name="${resource_name}" \
    -v name_match="${name_match}" \
    -v env_name="${env_name}" '
    function selected() {
      if (doc_kind != kind || doc_name == "") return 0
      if (name_match == "prefix") return index(doc_name, resource_name) == 1
      return doc_name == resource_name
    }
    function indent_of(line) {
      match(line, /^[[:space:]]*/)
      return RLENGTH
    }
    function finish_env() {
      if (!capturing) return
      if (mode == "value") print "value:" value
      else if (mode == "valueFrom") print "valueFrom:" refkind ":" refname ":" refkey
      else print "INVALID"
      capturing = 0
    }
    /^---$/ { finish_env(); in_env = 0; doc_kind = ""; doc_name = ""; next }
    /^kind: / { doc_kind = $2; next }
    /^  name: / && doc_name == "" { doc_name = $2; next }
    { if (!selected()) next }
    /^[[:space:]]+env:[[:space:]]*$/ && !in_env {
      in_env = 1
      env_indent = indent_of($0)
      next
    }
    in_env && /^[[:space:]]*[^[:space:]]/ && indent_of($0) <= env_indent {
      finish_env()
      in_env = 0
      next
    }
    in_env && $0 ~ "^[[:space:]]+- name: " env_name "$" {
      finish_env()
      capturing = 1
      mode = ""
      value = ""
      refkind = ""
      refname = ""
      refkey = ""
      next
    }
    in_env && /^[[:space:]]+- name: / { finish_env(); next }
    capturing && /^[[:space:]]+value: / {
      value = $0
      sub(/^[[:space:]]*value:[[:space:]]*/, "", value)
      if (value ~ /^".*"$/) {
        sub(/^"/, "", value)
        sub(/"$/, "", value)
      }
      mode = "value"
      next
    }
    capturing && /^[[:space:]]+valueFrom:[[:space:]]*$/ { mode = "valueFrom"; next }
    capturing && mode == "valueFrom" && /^[[:space:]]+(secretKeyRef|configMapKeyRef):[[:space:]]*$/ {
      refkind = $1
      sub(/:$/, "", refkind)
      next
    }
    capturing && mode == "valueFrom" && /^[[:space:]]+name: / { refname = $2; next }
    capturing && mode == "valueFrom" && /^[[:space:]]+key: / { refkey = $2; next }
    END { finish_env() }
  '
}

assert_values() {
  local kind="$1"
  local resource_name="$2"
  local name_match="$3"
  local env_name="$4"
  local expected="$5"
  local manifest="$6"
  local actual
  actual="$(env_records "${kind}" "${resource_name}" "${name_match}" "${env_name}" "${manifest}" | paste -sd ',' -)"
  if [[ "${actual}" != "${expected}" ]]; then
    echo "${kind} ${resource_name} ${env_name}: expected '${expected}', got '${actual}'" >&2
    exit 1
  fi
}

assert_absent() {
  local kind="$1"
  local resource_name="$2"
  local name_match="$3"
  local env_name="$4"
  local manifest="$5"
  local actual
  actual="$(env_records "${kind}" "${resource_name}" "${name_match}" "${env_name}" "${manifest}")"
  if [[ -n "${actual}" ]]; then
    echo "${kind} ${resource_name} ${env_name}: expected no entries, got '${actual}'" >&2
    exit 1
  fi
}
