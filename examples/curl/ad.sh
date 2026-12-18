#!/usr/bin/env bash
# Lajumate Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/lajumate/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://lajumate.ro/ad/casa-3-camere-zona-centrala-17000808
