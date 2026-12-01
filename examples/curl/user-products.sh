#!/usr/bin/env bash
# Get a seller's listings with the ScrapeBadger Depop Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/user-products.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/depop/get-user-products

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/depop/users/vintageinamerica/products" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'market=us'
