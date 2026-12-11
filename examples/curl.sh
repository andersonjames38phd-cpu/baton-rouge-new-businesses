#!/usr/bin/env bash
# Baton Rouge New Businesses - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~baton-rouge-new-businesses"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. New businesses in the latest 60 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "openedWithinDays": 60,
    "maxResults": 500
  }'

# 2. New restaurants and bars (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "openedWithinDays": 90,
    "naicsCodes": [
      "722"
    ],
    "maxResults": 200
  }'

# 3. New retail stores this month (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "openedWithinDays": 30,
    "industries": [
      "retail"
    ],
    "maxResults": 100
  }'
