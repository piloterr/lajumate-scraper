<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=lajumate-scraper"><img src="images/banner.png" alt="Lajumate Scraper API by Piloterr – scrape Lajumate data as JSON" width="100%"></a>
</p>

# Lajumate Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=lajumate-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Lajumate Scraper API** lets you extract public data from Lajumate as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Lajumate Ad API** — Read one LaJumate.ro classified as JSON: title, price, city and county, date, description, photos, attributes and views.
- **Lajumate Search API** — Read a LaJumate.ro listing page and get its ads with titles, prices, places, dates and photos as JSON.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Lajumate Ad API](#lajumate-ad-api) | `/v2/lajumate/ad` | 100 | Read one LaJumate.ro classified as JSON |
| [Lajumate Search API](#lajumate-search-api) | `/v2/lajumate/search` | 100 | Read a LaJumate.ro listing page and get its ads with titles, prices, places, dates and photos as JSON. |

## Table of contents

- [How it works](#how-it-works)
- [Lajumate Ad API](#lajumate-ad-api)
- [Lajumate Search API](#lajumate-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=lajumate-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Lajumate Ad API

Read one LaJumate.ro classified as JSON: title, price, city and county, date, description, photos, attributes and views.

`GET | POST https://api.piloterr.com/v2/lajumate/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL or path of one ad, under /ad/ and ending with its numeric ID. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/lajumate/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://lajumate.ro/ad/studio-cloud-9-evolution-2026-etaj-9-17295097",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type LajumateAd = {
  id?: string;
  url?: string;
  name?: string;
  image?: string;
  price?: number;
  views?: number;
  images?: string[];
  category?: string;
  location?: string;
  posted_at?: string;
  attributes?: {
    name?: string;
    value?: string;
  }[];
  categories?: string[];
  description?: string;
  seller_name?: unknown;
  seller_type?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://lajumate.ro/ad/studio-cloud-9-evolution-2026-etaj-9-17295097",
});

const response = await fetch(`https://api.piloterr.com/v2/lajumate/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as LajumateAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/lajumate/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://lajumate.ro/ad/studio-cloud-9-evolution-2026-etaj-9-17295097"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "17295097",
  "url": "https://lajumate.ro/ad/studio-cloud-9-evolution-2026-etaj-9-17295097",
  "name": "Studio | Cloud 9 Evolution | 2026 | Etaj 9 | Best Deal | Rea - Bucuresti (Bucuresti-Ilfov)",
  "image": "https://api-preprod.lajumate.ro/opt-image/media/i/big/7/172/17295097_studio-cloud-9-evolution-2026-etaj-9_11.webp",
  "price": 128500,
  "views": 276,
  "images": [
    "https://api-preprod.lajumate.ro/opt-image/media/i/big/7/172/17295097_studio-cloud-9-evolution-2026-etaj-9_11.webp",
    "https://api-preprod.lajumate.ro/opt-image/media/i/big/7/172/17295097_studio-cloud-9-evolution-2026-etaj-9_12.webp"
  ],
  "category": "Apartamente de vanzare",
  "location": "Bucuresti, Bucuresti-Ilfov",
  "posted_at": "2026-12-28",
  "attributes": [
    {
      "name": "Suprafață utilă (m²)",
      "value": "37"
    },
    {
      "name": "An constructie",
      "value": "2026"
    }
  ],
  "categories": [
    "Imobiliare",
    "Apartamente de vanzare"
  ],
  "description": "Cloud 9 Evolution este un proiect rezidential premium nZEB situat in cartierul Aviatiei, la doar 15 minute de mers pe jos de statiile de …",
  "seller_name": null,
  "seller_type": "Companie",
  "price_display": "128.500 eur"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | LaJumate ad ID. |
| `url` | string | Ad page URL. |
| `name` | string | Ad title. |
| `image` | string | First photo URL. |
| `price` | integer | Asking price, or null when the ad shows none. |
| `views` | integer | View count of the ad. |
| `images` | string[] | All photo URLs. |
| `category` | string | Most specific category of the ad. |
| `location` | string | City and county. |
| `posted_at` | string | Listing date, YYYY-MM-DD. |
| `attributes[]` | object[] | Characteristics of the ad, each with name and value. |
| `attributes[].name` | string |  |
| `attributes[].value` | string |  |
| `categories` | string[] | Category path, broadest first. |
| `description` | string | Full text written by the seller, in Romanian. |
| `seller_name` | null | Name shown for the seller account. |
| `seller_type` | string | Seller account type as LaJumate labels it, such as Companie. |
| `price_display` | string | Price with its currency, or Schimb/Donatie when there is no price. |

## Lajumate Search API

Read a LaJumate.ro listing page and get its ads with titles, prices, places, dates and photos as JSON.

`GET | POST https://api.piloterr.com/v2/lajumate/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of a listing page on lajumate.ro, a category or a search, at most 500 characters. A page number in the URL is kept. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/lajumate/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://lajumate.ro/anunturi/t/dacia",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type LajumateSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    image?: string;
    price?: number;
    location?: string;
    posted_at?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "https://lajumate.ro/anunturi/t/dacia",
});

const response = await fetch(`https://api.piloterr.com/v2/lajumate/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as LajumateSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/lajumate/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://lajumate.ro/anunturi/t/dacia"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "17316110",
      "url": "https://lajumate.ro/ad/dacia-logan-14-2009-17316110",
      "name": "Dacia Logan 1.4 2009",
      "image": "https://api-preprod.lajumate.ro/opt-image/media/i/big/0/173/17316110_dacia-logan-14-2009_6.webp",
      "price": 2650,
      "location": "Bucuresti, Bucuresti-Ilfov",
      "posted_at": "2026-12-28",
      "price_display": "2.650 eur"
    },
    {
      "id": "17106420",
      "url": "https://lajumate.ro/ad/dacia-duster-suv-2016-diesel-euro-6-17106420",
      "name": "Dacia Duster Suv 2016 diesel euro 6",
      "image": null,
      "price": 6300,
      "location": "Brasov",
      "posted_at": "2026-12-27",
      "price_display": "6.300 eur"
    }
  ],
  "pagination": {
    "next": "https://lajumate.ro/anunturi/t/dacia?page=2",
    "page": 1,
    "per_page": 28,
    "total_pages": 5,
    "total_results": 138
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Ads, each with id, name, url, price, price_display, location, posted_at and image. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].location` | string |  |
| `results[].posted_at` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page, total_results, total_pages and next (URL of the following page or null). |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Lajumate plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=lajumate-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Lajumate?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/lajumate/ad` **100**, `/v2/lajumate/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=lajumate-scraper) for plans.

### What data does the Lajumate API return?

Each endpoint returns structured JSON: **Lajumate Ad** — `id`, `url`, `name`, `image`, `price`, `views`; **Lajumate Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].image`, `results[].price`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=lajumate-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=lajumate-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=lajumate-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=lajumate-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Lajumate is a trademark of its respective owner. This repository is not affiliated with or endorsed by Lajumate. Examples are released under the MIT license.</sub>
