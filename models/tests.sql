/*with all_values as (

    select
        status as value_field,
        count(*) as n_records

    from analytics.dbt_tclark.stg_jaffle_shop__orders
    group by status

)

select *
from all_values
where value_field not in (
    'placed','shipped','completed','returned'
);
*/
select
    order_id,
    sum(amount) as total_amount
from {{ ref('stg_stripe__payments') }}
group by 1
having total_amount < 2