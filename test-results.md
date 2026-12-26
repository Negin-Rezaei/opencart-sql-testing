# Test Results

Environment: OpenCart 4.1.0.4, MariaDB 11.4

## Customer Registration

| Test ID | Date | Actual result | Status | Evidence |
|---|---|---|---|---|
| TC-REG-01 | 2026-12-26 | Registration succeeded on the page. The database has 1 matching customer: Sara Ahmadi, status 1, registration date saved. | Pass | [Query](queries/01_registration.sql), [Screenshot](screenshots/TC-REG-01/TC-REG-01-db.png) |
| TC-REG-02 | 2026-12-26 | 0 customers have the plain text password. The password column for the test customer contains a bcrypt hash. | Pass | [Query](queries/01_registration.sql), [Count](screenshots/TC-REG-02/TC-REG-02-count.png), [Hash](screenshots/TC-REG-02/TC-REG-02-hash.png) |
| TC-REG-03 | 2026-12-26 | Same email and uppercase email were both rejected with "Warning: E-Mail Address is already registered!". The database still has 1 customer with this email and no duplicates. | Pass | [Query](queries/01_registration.sql), [UI](screenshots/TC-REG-03/TC-REG-03-ui.png), [UI uppercase](screenshots/TC-REG-03/TC-REG-03-ui-uppercase.png), [Duplicates](screenshots/TC-REG-03/TC-REG-03-duplicates.png) |
| TC-REG-04 | 2026-12-26 | Empty First Name, Last Name, E-Mail and Password were each rejected with the expected message. No customer was saved for any of the 4 attempts. | Pass | [Query](queries/01_registration.sql), [First Name](screenshots/TC-REG-04/TC-REG-04-ui-firstname.png), [Last Name](screenshots/TC-REG-04/TC-REG-04-ui-lastname.png), [E-Mail](screenshots/TC-REG-04/TC-REG-04-ui-email.png), [Password](screenshots/TC-REG-04/TC-REG-04-ui-password.png), [Database](screenshots/TC-REG-04/TC-REG-04-db.png) |
| TC-REG-05 | 2026-12-26 | The browser blocked the form with "Please include an '@' in the email address". No customer was saved with an email without "@". Server-side validation was not checked in this test. | Pass | [Query](queries/01_registration.sql), [UI](screenshots/TC-REG-05/TC-REG-05-ui.png) |
