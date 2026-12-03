-- How many loyalty account holders are there in each tier? Show the tier and the count.

SELECT la.tier, COUNT(*) AS n
FROM loyalty_accounts la
GROUP BY la.tier
ORDER BY n DESC;

-- Show each order's ID next to the name of the restaurant it came from.

SELECT o.order_id, r.name
FROM orders o JOIN restaurants r
    ON o.restaurant_id = r.restaurant_id
GROUP BY r.name;

-- Show each menu item's name next to its restaurant's name.

SELECT mi.name, r.name
FROM menu_items mi JOIN restaurants r
    ON mi.restaurant_id = r.restaurant_id
GROUP BY r.name;


-- Show each loyalty account's tier next to the customer's name.

-- List all orders from Italian restaurants, newest first.

-- Show every reward transaction with the reward's name instead of its ID.

-- How many menu items does each restaurant offer? Show the restaurant's name.

-- How many orders has each driver delivered? Show the driver's name, busiest first.

-- Which reward has been used the most? Show its name.

-- Challenge: What is the average rating of reviews for each restaurant? Show the restaurant's name, rounded to 1 decimal place.
