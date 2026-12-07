-- 1. Calculate the running total of sales amount by sale date
SELECT d.date,
    -- Write your code here
    SUM(s.amount) OVER (ORDER BY d.date ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total_sales
FROM sales s
    JOIN dates d ON s.sale_date_id = d.date_id
ORDER BY d.date;

-- 2. Calculate the 3-day moving average of sales amount by sale date
SELECT d.date,
    -- Write your code here
    AVG(s.amount) OVER (ORDER BY d.date ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS moving_avg_sales_3day
FROM sales s
    JOIN dates d ON s.sale_date_id = d.date_id
ORDER BY d.date;

-- 3. For each employee, calculate their running total of sales amount over time
SELECT e.employee_id, e.first_name, d.date,
    -- Write your code here
    SUM(s.amount) OVER (PARTITION BY e.employee_id ORDER BY d.date ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS employee_running_total_sales
FROM sales s
    JOIN dates d ON s.sale_date_id = d.date_id
    JOIN employees e ON s.employee_id = e.employee_id
ORDER BY e.employee_id, d.date;

-- 4. For each employee, calculate a 2-period moving average of their sales achieved from performance reviews
SELECT e.employee_id, e.first_name, d.date,
    -- Write your code here
    AVG(ep.sales_achieved) OVER (PARTITION BY e.employee_id ORDER BY d.date ROWS BETWEEN 1 PRECEDING AND CURRENT ROW) AS moving_avg_sales_achieved_2review
FROM employee_performance ep
    JOIN dates d ON ep.review_date_id = d.date_id
    JOIN employees e ON ep.employee_id = e.employee_id
ORDER BY e.employee_id, d.date;