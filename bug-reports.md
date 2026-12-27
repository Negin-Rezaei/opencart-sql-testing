# Bug Reports

| Bug ID | Title | Severity | Status |
|---|---|---|---|
| [BUG-001](#bug-001) | Success message is shown when the quantity is 0 or negative | Minor | Open |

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
