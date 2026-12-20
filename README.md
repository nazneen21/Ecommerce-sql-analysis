# E-Commerce SQL Analysis (Olist)
**Summary:** Analyzed ~99K orders across 8 relational tables in PostgreSQL. Key findings: late deliveries (8% of orders) lowered review scores by ~1.7 points, and 97% of customers never made a second purchase.

**Dataset:** [Olist Brazilian E-Commerce on Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

## Goal
Analyze 100K+ orders from a Brazilian e-commerce marketplace using PostgreSQL to find insights on sales, customers, and delivery performance.

## Tools
PostgreSQL 19, pgAdmin 4, VS Code

## Dataset
Olist Brazilian E-Commerce Public Dataset (Kaggle). 8 tables loaded:
customers, sellers, products, category_translation, orders, order_items, order_payments, order_reviews.

## Project Structure
- `sql/01_create_tables.sql`: table definitions with primary and foreign keys
- `sql/02_row_count_check.sql`: row count validation after loading
- `sql/03_data_quality_checks.sql`: data quality checks
- `sql/04_create_views.sql`: clean views used by all analyses
- `sql/05_monthly_revenue.sql`: monthly revenue, orders, AOV, growth
- `sql/05_monthly_revenue.sql`: monthly revenue, orders, AOV, growth
- `sql/06_repeat_customers.sql`: one-time vs repeat customers
- `sql/07_top_categories.sql`: top categories and cumulative share
- `sql/08_delivery_vs_views.sql`: delivery performance vs review scores
- `sql/09_payments_methods.sql` : payment method mix and installments

## SQL Skills Demonstrated
CTEs, window functions(LAG, SUM OVER), views, DISTINCT ON, CASE logic, multi-table joins, aggregate filters, date functions.

## Data Quality Findings
- 97% of orders (96,478 of 99,441) are delivered; revenue analysis uses delivered orders only.
- 2,965 orders have no delivery date; excluded from delivery-time analysis.
- 8 delivered orders lack a delivery date; excluded from delivery-time analysis only.
- 0 orders with impossible dates (delivered before purchase).
- 814 duplicate review IDs; reduced to one review per order (latest) in the `clean_reviews` view


## Key Insights

### Sales performance
- Revenue grew rapidly through 2017, driven by order volume. Average order value stayed steady (~R$125-150), so growth came from more orders, not bigger baskets.
- November 2017 was the peak month (~R$988K revenue, +52% vs October), likely a Black Friday effect. December then fell 26.5%.
- Growth plateaued in 2018: monthly revenue stayed between ~R$830K and ~R$980K.
- 2016 data is sparse (Nov 2016 missing, Dec 2016 has 1 order), so trend analysis starts in January 2017. The data ends in August 2018.

### Customers
- 97% of customers (90,557 of 93,358) bought only once; just 3% (2,801) made a repeat purchase.
- Growth depends on acquiring new customers rather than retention, which explains the 2018 plateau.

### Products
- Revenue is diversified: the top category (health_beauty) contributes only 9.3% of revenue.  
- the top five categories generate ~40% of revenue and the top fourteen about 74%, so the 80/20 rule only loosely applies.

### Operations
- 8% of delivered orders (7,661) arrived after the estimated date.
- Late orders averaged a review score of 2.57 vs 4.29 for on-time orders, a gap of ~1.7 points.
- Late orders took 31.4 days on average vs 10.9 for on-time orders.

### Payments
- Credit card accounts for ~78.5% of payment value, followed by boleto (18%).
- Credit card customers use 3.5 installments on average; all other methods are paid in full.
- Order counts per method overlap, since one order can use multiple payment types.


## Recommendations
1. Plan inventory and logistics capacity ahead of the November peak.
2. Order volume stopped growing in 2018, so test retention and repeat-purchase strategies.
3. Launch retention campaigns (post-purchase emails, loyalty offers) aimed at the 97% of one-time buyers.
4. Prioritize inventory and marketing on the top 5 categories, while keeping the long tail for diversification.
5. Improve delivery-time estimates and carrier performance. Reducing late deliveries is the clearest lever for improving customer satisfaction.
6. Keep installment options prominent for credit card checkout, and promote boleto to capture customers without cards.

## How to Reproduce
1. Download the dataset from Kaggle (link above).
2. Create a PostgreSQL database and run `sql/01_create_tables.sql`.
3. Import each CSV into its matching table.
4. Run the other SQL files in numeric order.

## Limitations
- The relationship between late delivery and low reviews is a correlation, not proof of cause.
- Repeat-purchase analysis only covers about two years of data


