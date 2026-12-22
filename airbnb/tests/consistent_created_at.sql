WITH r AS (
select * from {{ref('fct_reviews')}}
),
l AS (
select * from {{ref("dim_listings_cleansed")}}
)
select 
r.listing_id,
r.review_date,
r.reviewer_name,
r.review_text,
r.review_sentiment,
l.listing_name,
l.minimum_nights,
l.host_id,
l.price,
l.created_at
from r
left join l
on r.listing_id = l.listing_id
where r.review_date < l.created_at