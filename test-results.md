# Test Results

**Environment:** OpenCart 4.1.0.4, MariaDB 11.4

## Customer Registration

**5 passed, 0 failed, 2 not run**

| Test ID | What was tested | Status |
|---|---|---|
| [TC-REG-01](#tc-reg-01) | Register with valid data | ✅ Pass |
| [TC-REG-02](#tc-reg-02) | Password is not stored as plain text | ✅ Pass |
| [TC-REG-03](#tc-reg-03) | Duplicate email is rejected | ✅ Pass |
| [TC-REG-04](#tc-reg-04) | Empty required fields are rejected | ✅ Pass |
| [TC-REG-05](#tc-reg-05) | Invalid email is rejected | ✅ Pass |
| TC-REG-06 | Password length limits | ⏸️ Not run |
| TC-REG-07 | Privacy Policy is required | ⏸️ Not run |

- Test cases: [customer_registration.feature](features/customer_registration.feature)
- SQL queries: [01_registration.sql](queries/01_registration.sql)

---

### TC-REG-01

**Register with valid data** | ✅ Pass | 2026-12-26

- **Page:** Registration succeeded.
- **Database:** 1 customer found, Sara Ahmadi, status 1, registration date saved.
- **Screenshots:** [Page](screenshots/TC-REG-01/TC-REG-01-ui.png), [Database](screenshots/TC-REG-01/TC-REG-01-db.png)

### TC-REG-02

**Password is not stored as plain text** | ✅ Pass | 2026-12-26

- **Database:** 0 customers have the plain text password. The saved value is a bcrypt hash.
- **Screenshots:** [Count](screenshots/TC-REG-02/TC-REG-02-count.png), [Hash](screenshots/TC-REG-02/TC-REG-02-hash.png)

### TC-REG-03

**Duplicate email is rejected** | ✅ Pass | 2026-12-26

- **Page:** The same email in lowercase and in uppercase was rejected with "Warning: E-Mail Address is already registered!".
- **Database:** Still 1 customer with this email, and no duplicate emails in the table.
- **Screenshots:** [Lowercase](screenshots/TC-REG-03/TC-REG-03-ui.png), [Uppercase](screenshots/TC-REG-03/TC-REG-03-ui-uppercase.png), [Database](screenshots/TC-REG-03/TC-REG-03-duplicates.png)

### TC-REG-04

**Empty required fields are rejected** | ✅ Pass | 2026-12-26

- **Page:** Empty First Name, Last Name, E-Mail and Password were each rejected with the expected message.
- **Database:** No customer was saved in any of the 4 attempts.
- **Screenshots:** [First Name](screenshots/TC-REG-04/TC-REG-04-ui-firstname.png), [Last Name](screenshots/TC-REG-04/TC-REG-04-ui-lastname.png), [E-Mail](screenshots/TC-REG-04/TC-REG-04-ui-email.png), [Password](screenshots/TC-REG-04/TC-REG-04-ui-password.png), [Database](screenshots/TC-REG-04/TC-REG-04-db.png)

### TC-REG-05

**Invalid email is rejected** | ✅ Pass | 2026-12-26

- **Page:** The browser blocked the form with "Please include an '@' in the email address".
- **Database:** No customer has an email without "@".
- **Note:** Only the browser check was tested, not the server check.
- **Screenshots:** [Page](screenshots/TC-REG-05/TC-REG-05-ui.png), [Database](screenshots/TC-REG-05/TC-REG-05-db.png)

---

## Shopping Cart

**1 passed, 2 failed, 0 not run**

| Test ID | What was tested | Status |
|---|---|---|
| [TC-CART-01](#tc-cart-01) | Add a product with a valid quantity | ✅ Pass |
| [TC-CART-02](#tc-cart-02) | Quantity lower than 1 is rejected | ❌ Fail |
| [TC-CART-03](#tc-cart-03) | Product line total matches the cart total | ❌ Fail |

- Test cases: [shopping_cart.feature](features/shopping_cart.feature)
- SQL queries: [02_shopping_cart.sql](queries/02_shopping_cart.sql)
- Bugs: [bug-reports.md](bug-reports.md)

---

### TC-CART-01

**Add a product with a valid quantity** | ✅ Pass | 2026-12-27

- **Page:** The success message was shown, and the cart shows 2 items of iPhone.
- **Database:** 1 cart row for Sara, product 40 (iPhone), quantity 2.
- **Screenshots:** [Message](screenshots/TC-CART-01/TC-CART-01-ui.png), [Cart](screenshots/TC-CART-01/TC-CART-01-cart.png), [Database](screenshots/TC-CART-01/TC-CART-01-db.png)

### TC-CART-02

**Quantity lower than 1 is rejected** | ❌ Fail | 2026-12-27

- **Page:** Quantity 0 and -5 were not rejected. The success message was shown, but the cart was empty.
- **Database:** 0 cart rows with a quantity lower than 1.
- **Bug:** [BUG-001](bug-reports.md#bug-001)
- **Screenshots:** [Page, 0](screenshots/TC-CART-02/TC-CART-02-ui-0.png), [Page, -5](screenshots/TC-CART-02/TC-CART-02-ui-minus5.png), [Database, 0](screenshots/TC-CART-02/TC-CART-02-db-0.png), [Database, -5](screenshots/TC-CART-02/TC-CART-02-db-minus5.png)

### TC-CART-03

**Product line total matches the cart total** | ❌ Fail | 2026-12-27

- **Page:** The totals match for quantity 1, but not for quantity 2 and 5.
- **Database:** Quantity 5 was saved correctly. The subtotal (5 x 101.00 = 505.00) matches the page.
- **Bug:** [BUG-002](bug-reports.md#bug-002)
- **Screenshots:** [Quantity 1](screenshots/TC-CART-03/TC-CART-03-qty-1.png), [Quantity 2](screenshots/TC-CART-01/TC-CART-01-cart.png), [Quantity 5](screenshots/TC-CART-03/TC-CART-03-qty-5.png), [Database](screenshots/TC-CART-03/TC-CART-03-db.png)
