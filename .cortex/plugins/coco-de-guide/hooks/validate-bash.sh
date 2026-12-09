#!/bin/bash
# validate-bash.sh — PreToolUse hook for the bash tool.
# Blocks any dbt command that targets production (--target prod, --target=prod, -t prod).
# Exit 2 + stderr = block (per CoCo Desktop hooks spec). Does not require jq.

INPUT=$(cat)

# Extract tool_input.command from the JSON payload (falls back to the whole payload).
CMD=$(printf '%s' "$INPUT" | sed -n 's/.*"command"[[:space:]]*:[[:space:]]*"\(\([^"\\]\|\\.\)*\)".*/\1/p')
[ -z "$CMD" ] && CMD="$INPUT"

if printf '%s' "$CMD" | grep -Eqi '(^|[^[:alnum:]_-])dbt([[:space:]]|\.exe)' &&
   printf '%s' "$CMD" | grep -Eqi '(--target|-t)([[:space:]]+|=)["'"'"']?prod["'"'"']?([^[:alnum:]_-]|$)'; then
  echo "BLOCKED: Direct production dbt runs are not allowed (detected '--target prod'). Deploy to production through the CI/CD pipeline instead (open a PR from a feature/<description> branch to main). Run dbt locally against the default dev target." >&2
  exit 2
fi

exit 0
