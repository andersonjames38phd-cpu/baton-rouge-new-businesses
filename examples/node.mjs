// Baton Rouge New Businesses - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// New restaurants and bars
const run = await client.actor('Turboextract/baton-rouge-new-businesses').call({
    "openedWithinDays": 90,
    "naicsCodes": [
        "722"
    ],
    "maxResults": 200
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.businessName, item.industry, item.address);
}
