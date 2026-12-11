"""Baton Rouge New Businesses - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# New businesses in the latest 60 days
run = client.actor("Turboextract/baton-rouge-new-businesses").call(run_input={
    "openedWithinDays": 60,
    "maxResults": 500
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("businessName"), item.get("industry"), item.get("address"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
