# Bug Reports

| Bug ID | Title | Severity | Status |
|---|---|---|---|
| [BUG-001](#bug-001) | Success message is shown when the quantity is 0 or negative | Minor | Open |
| [BUG-002](#bug-002) | Cart total is lower than the product line total when the quantity is more than 1 | Major | Open |

---

## BUG-001

**Success message is shown when the quantity is 0 or negative**

| | |
|---|---|
| **Severity** | Minor |
| **Found by** | [TC-CART-02](features/shopping_cart.feature) |
| **Environment** | OpenCart 4.1.0.4, MariaDB 11.4 |
| **Date** | 2026-12-27 |

**Steps to reproduce**

1. Log in and make sure the shopping cart is empty.
2. Open the iPhone product page.
3. Enter `0` in the Qty field and click **Add to Cart**.
4. Repeat with `-5`.

**Expected result**

The shop rejects the quantity and shows an error message.

**Actual result**

The shop shows "Success: You have added iPhone to your shopping cart!", but the cart is still empty.

**Database check**

The query returns 0 rows, so the product was not saved in the cart and the success message is wrong.

```sql
SELECT customer_id, product_id, quantity
FROM oc_cart
WHERE quantity < 1;
```

**Screenshots**

- Quantity 0: [Page](screenshots/TC-CART-02/TC-CART-02-ui-0.png), [Database](screenshots/TC-CART-02/TC-CART-02-db-0.png)
- Quantity -5: [Page](screenshots/TC-CART-02/TC-CART-02-ui-minus5.png), [Database](screenshots/TC-CART-02/TC-CART-02-db-minus5.png)

---

## BUG-002

**Cart total is lower than the product line total when the quantity is more than 1**

| | |
|---|---|
| **Severity** | Major |
| **Found by** | [TC-CART-03](features/shopping_cart.feature) |
| **Environment** | OpenCart 4.1.0.4, MariaDB 11.4 |
| **Date** | 2026-12-27 |

**Steps to reproduce**

1. Log in and make sure the shopping cart is empty.
2. Add 1 iPhone to the cart and open the shopping cart page.
3. Compare the total in the iPhone row with the cart total at the bottom.
4. Change the quantity to 2, then to 5, and compare again.

**Expected result**

Only one product is in the cart, with no shipping or discount, so both totals should be equal.

**Actual result**

| Quantity | iPhone row total | Cart total | Difference |
|---|---|---|---|
| 1 | $123.20 | $123.20 | $0.00 |
| 2 | $246.40 | $244.40 | $2.00 |
| 5 | $616.00 | $608.00 | $8.00 |

**Possible cause**

The fixed Eco Tax ($2.00) is counted for every item in the product row, but only once in the cart total. The shop owner should confirm which calculation is correct.

**Database check**

The quantity and base price are correct, and the subtotal (505.00) matches the page. The problem is in the tax calculation, not in the saved cart data.

```sql
SELECT cu.firstname, ca.product_id, ca.quantity, p.price,
       ROUND(ca.quantity * p.price, 2) AS sub_total
FROM oc_cart ca
JOIN oc_customer cu ON ca.customer_id = cu.customer_id
JOIN oc_product p ON ca.product_id = p.product_id;
```

**Screenshots**

[Quantity 1](screenshots/TC-CART-03/TC-CART-03-qty-1.png), [Quantity 2](screenshots/TC-CART-01/TC-CART-01-cart.png), [Quantity 5](screenshots/TC-CART-03/TC-CART-03-qty-5.png), [Database](screenshots/TC-CART-03/TC-CART-03-db.png)
