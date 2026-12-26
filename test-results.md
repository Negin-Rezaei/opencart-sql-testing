# Test Results

Environment: OpenCart 4.1.0.4, MariaDB 11.4

## Customer Registration

| Test ID | Date | Actual result | Status | Evidence |
|---|---|---|---|---|
| TC-REG-01 | 2026-12-26 | Registration succeeded on the page. The database has 1 matching customer: Sara Ahmadi, status 1, registration date saved. | Pass | [Query](queries/01_registration.sql), [Screenshot](screenshots/TC-REG-01-db.png) |
