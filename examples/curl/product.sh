#!/usr/bin/env bash
# Get product details with the ScrapeBadger Depop Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/product.sh

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/depop/products/viktageinamerica-carhartt-reworked-acid-wash-detroit-jacket-5d0b" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'market=us'
