-- Customer registration checks
-- Test cases: features/customer_registration.feature

-- TC-REG-01: Verify that the new customer is saved correctly
-- Expected: 1 row, Sara Ahmadi, status = 1, date_added is filled
SELECT firstname, lastname, email, status, date_added
FROM oc_customer
WHERE email = 'test1@example.com';

-- TC-REG-02: Verify that the password is not stored as plain text
-- Check 1: no customer has the plain password. Expected: 0
SELECT COUNT(*)
FROM oc_customer
WHERE password = 'Test@12345';

-- Check 2: a password is saved, and it is a hash. Expected: 1 row, value is not readable
SELECT email, password
FROM oc_customer
WHERE email = 'test1@example.com';
