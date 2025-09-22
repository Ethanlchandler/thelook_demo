# KPI: Average Order Value (AOV) by Month

**What it is:**  
Average order value across all completed orders per month.

**Why it matters:**  
Execs want to know how much each order is worth on average. A rising AOV signals effective upselling/cross-selling.

**How it works:**  
- Divides total monthly revenue by total unique orders.  
- Uses `COUNT(DISTINCT order_id)` to ensure no double-counting.  

This is useful for trend analysis and revenue optimization dashboards.