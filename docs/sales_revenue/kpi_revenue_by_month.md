# KPI: Total Revenue by Month

**What it is:**  
Total revenue generated each month from completed orders.

**Why it matters:**  
Execs track revenue trends over time to understand growth, seasonality, and overall business performance.

**How it works:**  
- Aggregates sales by month using `DATE_TRUNC`.  
- Filters out incomplete/cancelled orders.  
- Sums `sale_price` for all valid orders.  

This table can be used directly in dashboards to plot revenue trends.