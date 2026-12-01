"""Get product details with the ScrapeBadger Depop Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/product.py
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

product_id = "viktageinamerica-carhartt-reworked-acid-wash-detroit-jacket-5d0b"

response = requests.get(
    f"https://scrapebadger.com/v1/depop/products/{product_id}",
    headers={"X-API-Key": API_KEY},
    params={
        "market": "us",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
