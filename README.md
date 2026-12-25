# Order-to-Cash Analysis: Olist E-commerce

From order to payment, delivery and customer review: an analysis of 97,910 orders from Olist, a Brazilian online marketplace, using SQL, Excel and Power BI.

**Main finding:** only 6.8% of delivered orders arrived late, but late delivery is strongly linked to bad reviews. On-time orders score 4.29 out of 5 on average, and late orders score 2.27.

## The five questions

| # | Question | Short answer |
|---|---|---|
| 1 | How much revenue per month, and how fast does it grow? | R$ 15.69 million in 20 months. January to August 2018 is 140.3% above the same months of 2017. |
| 2 | How do customers pay? | 78.5% of revenue is paid by credit card, and 66.8% of card payments are split into 2 or more installments. |
| 3 | How many orders arrive after the promised date? | 6.8% of delivered orders, by 10.6 days on average. |
| 4 | Where does the revenue come from? | Three states bring in 62.5% of it. São Paulo state alone brings in 37.4%. |
| 5 | Do late deliveries get worse reviews? | Yes: 2.27 stars on average when late, against 4.29 when on time. |

The strongest next step would be to look into the three months and the states where delays concentrate (see [What this suggests](#what-this-suggests)).

All figures cover January 2017 to August 2018. Amounts are in Brazilian reais (R$).

## Dashboard

The Power BI dashboard has five pages, one per question. This is the page for the main finding:

![Dashboard page 5: average review score by delivery delay](images/page_5_reviews.png)

The other pages are shown with their results below.

## Results

### 1. Monthly revenue and growth

![Dashboard page 1: revenue and growth by month](images/page_1_revenue.png)

- Revenue for January to August went from R$ 3,575,957 in 2017 to R$ 8,594,666 in 2018 (**+140.3%**).
- The best month was **November 2017**, with R$ 1,172,639 from 7,423 orders. Black Friday fits this peak: November 24 was the busiest day of the 20 months, with 1,166 orders, 4.7 times the November daily average.
- In 2018, revenue stopped rising. Each month stayed between R$ 0.98 million and R$ 1.16 million.

### 2. Payment methods and installments

![Dashboard page 2: payment methods and installments](images/page_2_payments.png)

| Payment type | Orders | Revenue (R$) | Share of revenue |
|---|---:|---:|---:|
| Credit card | 75,390 | 12,308,514.90 | 78.5% |
| Boleto (payment slip) | 19,479 | 2,817,575.39 | 18.0% |
| Voucher | 3,734 | 348,890.86 | 2.2% |
| Debit card | 1,513 | 212,176.02 | 1.4% |

Larger payments tend to have more installments: the average is R$ 95.80 for one installment and R$ 411.24 for ten installments. The rise is not steady: nine installments average less than eight.

### 3. Late deliveries

![Dashboard page 3: late rate by month and by state](images/page_3_late_deliveries.png)

- **6,531 of 96,203** delivered orders arrived after the promised date.
- Three months hold 48.4% of all late orders: November 2017 (12.4% late), February 2018 (14.1%) and March 2018 (19.0%).
- Order volume alone does not explain it. January 2018 had almost as many orders as November 2017, but only 5.7% were late.
- The rate also differs by customer state: 12.1% in Rio de Janeiro (1,495 late orders) against 4.5% in São Paulo (1,817). Rio de Janeiro has 12.8% of delivered orders but 22.9% of the late ones.

### 4. Revenue by location

![Dashboard page 4: top 10 states and cities by revenue](images/page_4_states_cities.png)

| State | Orders | Revenue (R$) | Share of revenue | Average order (R$) |
|---|---:|---:|---:|---:|
| São Paulo (SP) | 41,022 | 5,864,107.01 | 37.4% | 142.95 |
| Rio de Janeiro (RJ) | 12,655 | 2,105,927.98 | 13.4% | 166.41 |
| Minas Gerais (MG) | 11,457 | 1,838,009.59 | 11.7% | 160.43 |

São Paulo leads through its number of orders, not their size: its average order is the lowest of the 27 states. The city of São Paulo alone brings in 13.7% of revenue.

Freight is 14.2% of what customers paid, but it does not explain most of the gap between states. Between Paraíba, the state with the highest average order (R$ 264.99), and São Paulo, freight accounts for about a quarter of the difference. The rest is the price of the items.

### 5. Late deliveries and reviews

| Delivery | Reviews | Average score |
|---|---:|---:|
| On time | 89,681 | 4.29 |
| 1 to 3 days late | 1,855 | 3.29 |
| 4 to 7 days late | 1,756 | 2.10 |
| 8 or more days late | 2,795 | 1.70 |

Among late orders, 62.4% of reviews give 1 or 2 stars, against 9.3% for on-time orders. This is a link, not proof that the delay causes the bad review: other reasons were not tested.

## What this suggests

These are points to look into, not proven solutions:

1. **Start with the three worst months.** November 2017, February 2018 and March 2018 hold almost half of all late orders. The data does not say what went wrong, so the next step is to compare sellers and destinations in those months.
2. **Look at Rio de Janeiro.** It is the second-largest market, and its late rate is almost three times São Paulo's.
3. **Watch the length of the delay, not only the late rate.** The average score is 3.29 with 1 to 3 days of delay and 1.70 with 8 days or more. A test could show whether shorter delays, or more realistic promised dates, improve reviews.

## Data

Source: [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) on Kaggle. The CSV files are not included here, so download them from Kaggle.

Five of its files are used:

| Table | Rows | Content |
|---|---:|---|
| `customers` | 99,441 | City and state |
| `orders` | 99,441 | Status, and purchase, delivery and promised dates |
| `order_payments` | 103,886 | Payment type, installments and amount |
| `order_reviews` | 99,224 | Score from 1 to 5 |
| `order_items` | 112,650 | Price and freight, used in the follow-up checks |

```mermaid
erDiagram
    customers ||--o{ orders : places
    orders ||--o{ order_payments : "is paid by"
    orders ||--o{ order_reviews : receives
    orders ||--o{ order_items : contains
```

## Definitions

- **Revenue:** everything customers paid, freight included, by month of purchase. Canceled and unavailable orders are excluded.
- **Late order:** delivered on a day after the estimated delivery date. Only delivered orders with a delivery date are counted.
- **Average order:** revenue divided by the number of orders.

## Checks

- All five tables have the same number of rows as their CSV files.
- Revenue by month, by payment type and by state adds up to the same total: R$ 15,687,157.17.
- Late orders by month and by state add up to the same total: 6,531.
- Payments match item prices plus freight, with a difference of 0.02%.
- All SQL files were run again from start to finish on the same CSV files, in a separate MariaDB database, and gave the same results.

The `Checks` sheet of the Excel file shows these comparisons.

## Data limits

- **Excluded months:** September, October and December 2016 (1, 293 and 1 orders) and September 2018 (1 order) are almost empty, and November 2016 is missing. Keeping them would give meaningless growth figures.
- **Missing delivery dates:** 2,965 orders in the full dataset have no delivery date, so they are not in questions 3 and 5.
- **Reviews are not orders:** 643 delivered orders have no review and 523 have more than one, so question 5 counts reviews.
- **Data error:** two credit card payments show 0 installments. They were kept, because two payments out of 75,676 do not change the results.
- **Revenue is not profit:** the dataset does not contain Olist's or the sellers' costs.

## Repository

```
├── README.md
├── excel/
│   └── olist_order_to_cash.xlsx     results, charts and checks
├── images/                          dashboard pages shown above
├── powerbi/
│   └── olist_dashboard_v2.pbix      five-page dashboard
└── sql/
    ├── 01_create_tables.sql
    ├── 02_load_data.sql
    ├── 03_check_load.sql
    ├── 04_q1_monthly_revenue.sql
    ├── 05_q2_payments.sql
    ├── 06_q3_late_deliveries.sql
    ├── 07_q4_revenue_by_location.sql
    ├── 08_q5_reviews_vs_delay.sql
    └── 09_follow_up_checks.sql      Black Friday, freight and review counts
```

The dashboard file contains a copy of the imported data, so it opens in Power BI Desktop without the database.

## How to run it

1. Install [XAMPP](https://www.apachefriends.org/) and start Apache and MySQL. XAMPP's database is MariaDB, which is very close to MySQL.
2. Download the dataset from Kaggle and unzip it.
3. In `sql/02_load_data.sql`, replace the folder path `C:/olist/` with your own.
4. In phpMyAdmin, run the SQL files in order, from 01 to 09. File 03 lists the row counts you should see.

## Tools

SQL (MariaDB), Excel, Power BI and GitHub.

## Author

Redallah Tarkaoui
