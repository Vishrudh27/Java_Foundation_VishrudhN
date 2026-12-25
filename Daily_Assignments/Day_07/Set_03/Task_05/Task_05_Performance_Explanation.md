# DAY 07 Set 03 Task 05

**Name: Vishrudh N**  
**Batch: 9**

## Performance improvements for 100 times larger data

If the data grows 100 times, the existing queries will still work, but they may take more time. I would check the execution plans and make changes wherever needed.

| No. | Business question | Changes I would make |
|---|---|---|
| 1 | Products with a return rate above 10% | I would check indexes on sales.product_id and returns.sale_id and keep the existing return aggregation before joining to avoid counting sales twice. |
| 2 | Customers with returns but no refund | I would try NOT EXISTS instead of LEFT JOIN with NULL checking and check the index on refunds.return_id. |
| 3 | Store with the highest refund value | I would use a store-wise refund summary if this report is run frequently, so the totals do not need to be calculated every time. |
| 4 | Employees and their managers | I would check the indexes on employee_id and manager_id and keep the self join. |
| 5 | Products that have never been returned | I would try NOT EXISTS instead of grouping and counting all matching returns. |
| 6 | Customers who returned more than one product unit | I would check indexes on sales.customer_id and returns.sale_id and aggregate return quantities before joining where useful. |
| 7 | Total refund amount for each store | I would use a regularly updated store-wise refund summary if repeated calculations become slow. I would still include stores with zero refunds. |
| 8 | All stores with their return details | I would check indexes on sales.store_id and returns.sale_id and use pagination when displaying large results. |
| 9 | Return details with customer and product names | I would check the foreign key indexes and retrieve only the required columns and records. |
| 10 | Total returned quantity for each product | I would use a product-wise return summary if the report is frequently used and retain products with zero returns. |

## Data volume comparison

| Table | Current records | After 100 times growth |
|---|---:|---:|
| customers | 10 | 1,000 |
| products | 10 | 1,000 |
| stores | 6 | 600 |
| employees | 10 | 1,000 |
| sales | 30 | 3,000 |
| returns | 15 | 1,500 |
| refunds | 12 | 1,200 |
| **Total** | **93** | **9,300** |

## Performance verification

I would use EXPLAIN ANALYZE to check the execution time and rows processed before and after making changes. I would also check existing indexes before creating new ones to avoid duplicate indexes.

These are proposed improvements, not measured results. At 9,300 records, the existing queries may already perform well, so I would only introduce additional indexes or summary tables if testing shows a need.
