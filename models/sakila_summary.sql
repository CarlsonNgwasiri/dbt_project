-- models/sakila_summary.sql

with customer_country as (
    select
        cu.customer_id,
        co.country
    from {{ source('sakila', 'customer') }} cu
    join {{ source('sakila', 'address') }} a on cu.address_id = a.address_id
    join {{ source('sakila', 'city') }} ci on a.city_id = ci.city_id
    join {{ source('sakila', 'country') }} co on ci.country_id = co.country_id
),

category_revenue as (
    select
        fc.category_id,
        c.name as category_name,
        sum(p.amount) as total_revenue,
        count(distinct r.rental_id) as total_rentals
    from {{ source('sakila', 'payment') }} p
    join {{ source('sakila', 'rental') }} r on p.rental_id = r.rental_id
    join {{ source('sakila', 'inventory') }} i on r.inventory_id = i.inventory_id
    join {{ source('sakila', 'film') }} f on i.film_id = f.film_id
    join {{ source('sakila', 'film_category') }} fc on f.film_id = fc.film_id
    join {{ source('sakila', 'category') }} c on fc.category_id = c.category_id
    group by fc.category_id, c.name
),

store_revenue as (
    select
        s.store_id,
        sum(p.amount) as total_revenue,
        count(distinct r.rental_id) as total_rentals
    from {{ source('sakila', 'payment') }} p
    join {{ source('sakila', 'rental') }} r on p.rental_id = r.rental_id
    join {{ source('sakila', 'inventory') }} i on r.inventory_id = i.inventory_id
    join {{ source('sakila', 'store') }} s on i.store_id = s.store_id
    group by s.store_id
),

top_rented_films as (
    select
        f.film_id,
        f.title,
        count(r.rental_id) as total_rentals
    from {{ source('sakila', 'rental') }} r
    join {{ source('sakila', 'inventory') }} i on r.inventory_id = i.inventory_id
    join {{ source('sakila', 'film') }} f on i.film_id = f.film_id
    group by f.film_id, f.title
    order by total_rentals desc
    limit 10
),

customers_by_country as (
    select
        country,
        count(distinct customer_id) as total_customers
    from customer_country
    group by country
)

select 
    cbc.country,
    cbc.total_customers,
    sr.store_id,
    sr.total_revenue as store_revenue,
    sr.total_rentals as store_rentals,
    cr.category_name,
    cr.total_revenue as category_revenue,
    cr.total_rentals as category_rentals,
    trf.title as top_rented_film,
    trf.total_rentals as film_rentals
from customers_by_country cbc
left join store_revenue sr on true
left join category_revenue cr on true
left join top_rented_films trf on true
limit 50
