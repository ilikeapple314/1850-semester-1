SELECT mi.name, r.restaurant_id
FROM menu_items mi JOIN restaurants r 
ON mi.restaurant_id = r.restaurant_id
LEFT JOIN order_items oi
ON oi.item_id = mi.item_id
WHERE oi.item_id IS NULL;