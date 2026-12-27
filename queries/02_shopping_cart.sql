-- Shopping cart checks
-- Test cases: features/shopping_cart.feature

-- TC-CART-01: Verify that the product is saved in the customer's cart
-- Expected: 1 row, Sara, product_id = 40 (iPhone), quantity = 2
SELECT ca.customer_id, cu.firstname, ca.product_id, ca.quantity
FROM oc_cart ca
JOIN oc_customer cu ON ca.customer_id = cu.customer_id;

-- TC-CART-02: Verify that no cart row has a quantity lower than 1
-- Expected: 0 rows
SELECT customer_id, product_id, quantity
FROM oc_cart
WHERE quantity < 1;

-- TC-CART-03: Calculate the cart subtotal from the saved quantity and base price
-- Expected: sub_total is equal to the Sub-Total on the cart page (quantity 5 = 505.00)
SELECT cu.firstname, ca.product_id, ca.quantity, p.price,
       ROUND(ca.quantity * p.price, 2) AS sub_total
FROM oc_cart ca
JOIN oc_customer cu ON ca.customer_id = cu.customer_id
JOIN oc_product p ON ca.product_id = p.product_id;
