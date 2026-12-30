# E-commerce Delivery Delay Analysis

## Business question
Why are orders delivered late, how is this linked to customer ratings, and can risky orders be spotted early?

## Dataset
[Olist Brazilian E-Commerce](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (Kaggle). Raw data files are not included in this repository.

## Tools
Excel, PostgreSQL, Python (pandas, matplotlib, scikit-learn), Power BI

## Method
1. **Excel:** marked each delivered order as Late or On time, and compared ratings.
2. **SQL:** verified the Excel results and analysed late orders by customer state.
3. **Python:** studied monthly trends and created features.
4. **Machine learning:** predicted late delivery with Logistic Regression and Random Forest.
5. **Power BI:** built a 3-page dashboard (Overview, Delay Causes, High Risk Orders).

An order is **late** if it was delivered after the estimated delivery date. Orders that were not delivered, or had no delivery date, were excluded.

## Key findings
- 6,534 of 96,470 delivered orders were late (6.8%).
- Average rating was 2.27 for late orders and 4.29 for on-time orders.
- Late deliveries peaked for orders placed in March 2018 (19.0%).
- AL had the highest late percentage (21.4%).
- RJ had both a high number of late orders (1,495) and a high late percentage (12.1%).
- Orders from a seller in another state were late more often (8.0% vs 4.5%).

## Model results
The data was split by purchase date: the oldest 80% for training and the newest 20% for testing.

| Model | Average precision |
|---|---|
| Random guess (share of late orders in test data) | 0.035 |
| Logistic Regression | 0.068 |
| Random Forest | 0.052 |

Logistic Regression found 80% of late orders (recall), but only 6% of the orders it flagged were actually late (precision).

## Recommendations
- Investigate deliveries to RJ first (sellers, routes and couriers).
- Check what happened in February and March 2018 before the next busy period.
- Review delivery date estimates for orders shipped between states.

## Limitations
- These findings show links, not causes.
- The model is a weak first version and is not ready for real business decisions.
- For orders with several sellers, only the first seller's state was used.

## Next improvements
Add customer-seller distance and each seller's past late rate.

## Dashboard
![Overview](images/overview.png)
![Delay Causes](images/delay_causes.png)
![High Risk Orders](images/high_risk_orders.png)
