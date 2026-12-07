-- Which five registered brokerages represent the most matched listings?
-- The inner join leaves listings without a brokerage match out of the ranking.
SELECT b.brokerage_name, COUNT(*) AS total_listings
FROM public.listings l
JOIN public.brokerages b ON l.brokerage_id = b.brokerage_id
GROUP BY b.brokerage_name
ORDER BY total_listings DESC
LIMIT 5;
