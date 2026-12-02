# Online Retail Revenue Analysis (SQL + Power BI)

**Question:** Where does revenue come from (products, countries, customers), and how does it change month to month?

<img width="1439" height="791" alt="Dashboardretail png" src="https://github.com/user-attachments/assets/c421ca39-5449-49e9-b239-c4b15e27f1ec" />

## Data
UCI Online Retail II (https://archive.ics.uci.edu/dataset/502/online+retail+ii): 1,067,371 transactions from a UK-based online gift retailer, Dec 2009 to Dec 2011.

## Tools
MySQL (cleaning + analysis), Power BI (dashboard, DAX measures)

## Cleaning (1,067,371 → 1,003,357 rows)
| Step | Removed | Why |
|---|---|---|
| Cancelled invoices (start with "C") | 19,494 | Returns, not sales |
| Quantity ≤ 0 | 3,457 | Not valid sales |
| Price ≤ 0 | 2,750 | Free/adjustment rows |
| Non-product codes (postage, fees, etc.) | 4,647 | Not product revenue |
| Exact duplicates | 33,664 | 67% came from overlapping Dec 2010 data |
| 2 huge orders cancelled minutes later | 2 | £245,653 of fake revenue (80,995 and 74,215 units) |

## Key Findings
- **Total revenue: £19.41M** across 39,519 orders (avg order £491).
- **Strong seasonality:** revenue ramps Sep to Nov every year, peaking in Nov (£1.45M in Nov 2011). February is the low point (~£0.5M).
- **UK = 85.4% of revenue.** Next biggest: EIRE (3.2%), Netherlands (2.8%), Germany (2.0%), France (1.6%).
- **Top product:** Regency Cakestand 3 Tier (£330,590).
- **Top customer** (18102) spent £580,987, 3.5% of known-customer revenue.

## Limitations
- ~13% of revenue (£2.59M) has no customer ID. It's kept in revenue totals but excluded from customer analysis.
- Dec 2011 has only 9 days of data, so it's excluded from the monthly chart.
- Only the 2 large cancelled orders were matched to their cancellations. Smaller matches may remain.

## Files
- queries.sql: cleaning + analysis queries
- .pbix: Power BI dashboard (open in Power BI Desktop)
- dashboard.png: screenshot
