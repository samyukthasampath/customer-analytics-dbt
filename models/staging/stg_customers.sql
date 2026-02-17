select
  customer_id,
  cast(signup_date as date) as signup_date,
  lower(segment) as segment,
  lower(plan) as plan,
  cast(monthly_revenue as double) as monthly_revenue,
  lower(region) as region,
  cast(is_churned as integer) as is_churned
from {{ ref('raw_customers') }}
