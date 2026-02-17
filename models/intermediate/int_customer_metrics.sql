select
    customer_id,
    signup_date,
    segment,
    plan,
    region,
    monthly_revenue,
    is_churned,

    -- tenure in months
    date_diff('month', signup_date, current_date) as tenure_months,

    -- estimated lifetime value
    date_diff('month', signup_date, current_date) * monthly_revenue as est_lifetime_value,

    -- churn flag as boolean
    case
        when is_churned = 1 then true
        else false
    end as churned_flag

from {{ ref('stg_customers') }}
