#!/usr/bin/env bash
# Search Depop listings with the ScrapeBadger Depop Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/depop/search-items

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/depop/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=vintage carhartt jacket' \
  --data-urlencode 'market=us'
