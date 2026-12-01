// Get a seller's listings with the ScrapeBadger Depop Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/user-products.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/depop/get-user-products

const username = 'vintageinamerica';
const params = new URLSearchParams({
  market: 'us',
});

const response = await fetch(`https://scrapebadger.com/v1/depop/users/${encodeURIComponent(username)}/products?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
