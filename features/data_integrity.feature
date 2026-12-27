@data-integrity
Feature: Data integrity of customers and orders
  As a QA tester
  I want to check the stored data directly with SQL
  So that I can find invalid data that the website does not show

  # These scenarios run on a separate practice copy of the database.
  # TC-DB-01 checks the original OpenCart table design.
  # TC-DB-02 and TC-DB-03 look for faulty records that are added to the copy on purpose.

  Background:
    Given I am connected to the practice copy of the database

  @TC-DB-01 @constraint
  Scenario: The database rejects a duplicate customer email
    Given a customer exists with email "test1@example.com"
    When I insert a second customer with email "test1@example.com" directly with SQL
    Then the database should reject the insert with a duplicate entry error
    And the database should contain exactly 1 customer with email "test1@example.com"

  @TC-DB-02 @orphan-records
  Scenario: Every order of a registered customer belongs to an existing customer
    # Guest orders have customer_id = 0 and are not included.
    When I search for orders whose customer_id does not exist in the customer table
    Then the query should return 0 rows

  @TC-DB-03 @calculation
  Scenario: The order subtotal matches the sum of its products
    When I compare the "sub_total" of each order with the sum of its product totals
    Then the query should return 0 orders with a difference
