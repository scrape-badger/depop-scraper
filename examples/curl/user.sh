#!/usr/bin/env bash
# Get a seller's shop profile with the ScrapeBadger Depop Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/user.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/depop/get-user

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/depop/users/vintageinamerica" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'market=us'
