# Baton Rouge New Businesses: Louisiana Business Leads by Industry

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/baton-rouge-new-businesses)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20business-brightgreen)](#pricing)

**Export new businesses registered in East Baton Rouge Parish with business and legal name, ownership type, NAICS code, industry, account type, open date, physical address and mailing address.** Retail, restaurants, contractors, health care, professional services and more. Filter by industry, NAICS code, ownership or keyword. No API key.

176 businesses opened sales tax accounts in East Baton Rouge Parish in the 60 days to 11 December. Retail trade led with 63, then personal and other services (25) and food services (18).

**Try it now →** [apify.com/Turboextract/baton-rouge-new-businesses](https://apify.com/Turboextract/baton-rouge-new-businesses)

---

## Why this exists

- East Baton Rouge Parish publishes every registered business with short column codes and new accounts mixed in with old ones.
- Some businesses register with an open date weeks ahead, which crowds a simple newest-first list.
- Industry sits in NAICS codes and group names that need filtering by prefix or word.
- Distributors, banks and agencies want new Baton Rouge businesses by industry in one sheet.

---

## Who this is for

- **Food and beverage distributors** and wholesalers
- **Business banking, payments and insurance** reps
- **Accountants, payroll and IT** service providers
- **Signage, fit-out, cleaning and security** firms
- **Marketing agencies** offering launch campaigns in Baton Rouge

---

## What you get

```json
{
  "businessName": "BABYLONIA",
  "legalName": "3 KINGS BD LLC",
  "ownership": "LLC",
  "accountType": "No Occupational License",
  "naicsCode": "722000",
  "industry": "Food Services & Drinking Places",
  "industryGroup": "Accommodation and Food Services",
  "openDate": "2026-12-04",
  "status": "Open",
  "address": "10404 COURSEY BLVD STE D",
  "city": "Baton Rouge",
  "state": "LA",
  "zip": "70816",
  "mailingAddress": "7469 SAGE MEADOW DR, Denham Springs, LA, 70726",
  "taxDistrict": "St. George (EBR Sch Dist) 1700",
  "accountNumber": "00947540"
}
```

---

## How it works

```mermaid
flowchart LR
    A[Days and filters] --> B[EBR Parish business registrations on Open Data BR] --> C[Newest openings first] --> D[Clean rows with NAICS industry]
```

---

## Quick start

1. Click **Try for free**.
2. Set **Opened within days**, like 60.
3. Add **Industries**, like `food services`, or **NAICS codes**, like `23`.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~baton-rouge-new-businesses/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"openedWithinDays": 30, "naicsCodes": ["722"], "maxResults": 500}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/baton-rouge-new-businesses").call(run_input={"industries": ["retail"]})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["businessName"], row["industry"], row["address"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `openedWithinDays` | 60 | Accounts opened in the last N days |
| `includeFutureOpenings` | false | Include businesses with an open date ahead |
| `industries` | – | Words in the NAICS industry or account type |
| `naicsCodes` | – | NAICS code prefixes |
| `ownershipTypes` | – | LLC, Corporation, Sole Proprietor and more |
| `keywords` | – | Words in the business or legal name |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per business delivered.** 1,000 businesses cost $2.

| Option | 1,000 businesses |
|---|---|
| **Baton Rouge New Businesses** | **$2** |
| Paid Louisiana business lead lists | $100s per month |
| Checking parish records by hand | hours every week |

---

## Common use cases

- **New business outreach** by industry in Baton Rouge
- **Restaurant and retail leads** for distributors and suppliers
- **Field sales routes** by ZIP code
- **Formation trends** by NAICS industry
- **Datasets** on Louisiana business formation for research or AI

---

## Tips for best results

- Schedule a weekly run with **Opened within days** at 7.
- Turn on **Include future open dates** to catch businesses that register before opening day.
- The legal name often reveals the owning LLC behind a trade name.

---

## Pairs well with

- [US City New Businesses](https://apify.com/Turboextract/us-city-new-businesses): new businesses in Chicago, Los Angeles and San Francisco
- [New Business Registrations](https://apify.com/Turboextract/new-business-registrations): new companies in five US states
- [New Restaurant Openings](https://apify.com/Turboextract/new-restaurant-openings): new restaurants in NYC and Chicago

---

## FAQ

**Do I need a key?** No. The actor reads the Businesses Registered with EBR Parish dataset on Open Data BR.

**What counts as new?** A business whose parish sales tax account open date falls in your window.

**Are phone numbers included?** No. The parish does not publish them.

**How fresh is the data?** The parish updates it daily.

---

## SEO keywords

Baton Rouge new businesses, East Baton Rouge Parish business list, Louisiana new business leads, new businesses Baton Rouge, Louisiana business registrations, Baton Rouge business directory export, Louisiana B2B leads

---

## Support

- Actor page: https://apify.com/Turboextract/baton-rouge-new-businesses
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
