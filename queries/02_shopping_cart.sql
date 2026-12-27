-- Shopping cart checks
-- Test cases: features/shopping_cart.feature

-- TC-CART-01: Verify that the product is saved in the customer's cart
-- Expected: 1 row, Sara, product_id = 40 (iPhone), quantity = 2
SELECT ca.customer_id, cu.firstname, ca.product_id, ca.quantity
FROM oc_cart ca
JOIN oc_customer cu ON ca.customer_id = cu.customer_id;
