// Get product details with the ScrapeBadger Depop Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/product.mjs  (Node.js 18+)

const productId = 'viktageinamerica-carhartt-reworked-acid-wash-detroit-jacket-5d0b';
const params = new URLSearchParams({
  market: 'us',
});

const response = await fetch(`https://scrapebadger.com/v1/depop/products/${encodeURIComponent(productId)}?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
