#!/usr/bin/env bash
# check-pii.sh — scan staged files for PII patterns
# Patterns: email addresses, UK phone numbers, UK postcodes, NHS numbers

set -euo pipefail

FAILED=0

# Colours
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

declare -A PATTERNS=(
  ["Email address"]='[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}'
  ["UK phone number"]='(\+44|0)[0-9 \-]{9,13}'
  ["UK postcode"]='[A-Z]{1,2}[0-9][0-9A-Z]?[[:space:]]?[0-9][A-Z]{2}'
  ["NHS number"]='[0-9]{3}[[:space:]\-]?[0-9]{3}[[:space:]\-]?[0-9]{4}'
)

for file in "$@"; do
  [[ -f "$file" ]] || continue

  for label in "${!PATTERNS[@]}"; do
    pattern="${PATTERNS[$label]}"
    matches=$(grep -nEo "$pattern" "$file" 2>/dev/null || true)

    if [[ -n "$matches" ]]; then
      echo -e "${RED}[check-pii] $label found in $file:${NC}"
      echo "$matches" | while IFS= read -r match; do
        echo -e "  ${YELLOW}$match${NC}"
      done
      FAILED=1
    fi
  done
done

if [[ "$FAILED" -ne 0 ]]; then
  echo ""
  echo -e "${RED}[check-pii] Commit blocked — remove or redact PII before committing.${NC}"
  exit 1
fi

exit 0
