select * from customer limit 20

-- Receita Total por Gênero
select
	gender,
	SUM(purchase_amount) as revenue,
	COUNT(*) as total_orders,
	ROUND(AVG(purchase_amount),2) as avg_ticket
from 
	customer 
group by 
	gender

-- Quais clientes utilizaram desconto, mas ainda assim gastaram mais do que a média das compras?

select
	customer_id,
	purchase_amount
from 
	customer
where
	discount_applied = 'Yes' and purchase_amount >= (select AVG(purchase_amount) from customer)

-- Quais são os 5 produtos com a maior média de avaliação (review rating)?

select 
    item_purchased,
    ROUND(AVG(review_rating)::numeric,2) as avg_rating
from 
    customer
group by
    item_purchased
order by
    avg_rating DESC  
LIMIT 5;             

-- Compare a média do valor das compras entre o Frete Padrão (Standard) e o Expresso (Express).

select
	shipping_type,
	ROUND(AVG(purchase_amount),2) as avg_revenue 
from
	customer
where
	shipping_type = 'Standard' or shipping_type = 'Express'
group by
	shipping_type

-- Clientes assinantes gastam mais? Compare o gasto médio e a receita total entre assinantes e não assinantes.

select 
	subscription_status,
	count(customer_id) as total_customers,
	SUM(purchase_amount) as total_revenue,
	ROUND(AVG(purchase_amount), 2) as avg_spend
from
	customer
group by
	subscription_status

-- Quais são os 5 produtos com a maior porcentagem de compras com descontos aplicados?

select
	item_purchased,
	ROUND(100 * SUM(CASE WHEN discount_applied = 'Yes' THEN 1 ELSE 0 END) / count(*), 2) as discount_rate
from 
	customer
group by
	item_purchased
order by
	discount_rate desc
limit 5
	


-- Segmente os clientes em 'New' (Novo), 'Returning' (Recorrente) e 'Loyal' (Leal)
-- com base no número de compras anteriores e mostre a contagem de cada segmento.

with customer_type as (
	select 
		customer_id,
		previous_purchases,
	CASE
		WHEN previous_purchases = 1 THEN 'New'
		WHEN previous_purchases BETWEEN 2 and 10 THEN 'Returning'
		ElSE 'Loyal'
		END as customer_segment
	from
		customer
)

select 
	customer_segment,
	count(*) as "Number of Customers"
from 
	customer_type
group by
	customer_segment

-- Quais são os top 3 produtos mais comprados dentro de cada categoria?

with item_counts as (
	select
		category,
		item_purchased,
		COUNT(customer_id) as total_orders,
		ROW_NUMBER() over(partition by category order by count(customer_id) DESC) as item_rank
	from
		customer
	group by
		category,
		item_purchased 
)

select
	item_rank,
	category,
	item_purchased,
	total_orders
from
	item_counts
where
 	item_rank <= 3

-- Clientes recorrentes (mais de 5 compras) têm maior probabilidade de assinar?

select
	subscription_status,
	count(customer_id) as repeat_buyers
from 
	customer
where
	previous_purchases > 5
group by subscription_status

-- Qual é a contribuição de receita de cada faixa etária?

select
	age_group,
	SUM(purchase_amount) as total_revenue
from
	customer
group by
	age_group
order by total_revenue desc
