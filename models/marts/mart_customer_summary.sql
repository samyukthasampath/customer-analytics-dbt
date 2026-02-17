select
    segment,
    plan,
    region,

    count(*) as total_customers,

    sum(case when churned_flag then 1 else 0 end) as churned_customers,

    round(
        sum(case when churned_flag then 1 else 0 end) * 1.0 / count(*),
        4
    ) as churn_rate,

    round(avg(monthly_revenue), 2) as avg_monthly_revenue,

    round(sum(monthly_revenue), 2) as total_monthly_revenue,

    round(avg(est_lifetime_value), 2) as avg_estimated_ltv

from {{ ref('int_customer_metrics') }}

group by segment, plan, region
