-- Customer registration checks
-- Test cases: features/customer_registration.feature

-- TC-REG-01: Verify that the new customer is saved correctly
-- Expected: 1 row, Sara Ahmadi, status = 1, date_added is filled
SELECT firstname, lastname, email, status, date_added
FROM oc_customer
WHERE email = 'test1@example.com';
