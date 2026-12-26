@registration
Feature: Customer registration
  As a visitor of the online shop
  I want to create an account
  So that I can log in and place orders

  # Each scenario is checked twice: on the page (UI) and in the oc_customer table (SQL).

  Background:
    Given I am not logged in
    And I am on the "Register Account" page

  @TC-REG-01 @smoke @positive
  Scenario: Register with valid data
    Given no customer exists in the database with email "test1@example.com"
    When I register with the following details:
      | First Name | Last Name | E-Mail            | Password   |
      | Sara       | Ahmadi    | test1@example.com | Test@12345 |
    And I accept the Privacy Policy
    And I click "Continue"
    Then I should see the heading "Your Account Has Been Created!"
    And the database should contain exactly 1 customer with email "test1@example.com"
    And the customer record should have these values:
      | firstname | lastname | status |
      | Sara      | Ahmadi   | 1      |
    And the registration date should be saved

  @TC-REG-02 @security
  Scenario: Password is not stored as plain text
    Given a customer registered with email "test1@example.com" and password "Test@12345"
    When I look up the customer in the database by email "test1@example.com"
    Then the password column should not be empty
    And the password column should not contain "Test@12345"

  @TC-REG-03 @negative
  Scenario Outline: Reject an email that is already registered
    Given a customer already exists with email "test1@example.com"
    When I try to register with email "<email>" and otherwise valid data
    Then I should see the error "Warning: E-Mail Address is already registered!"
    And the database should still contain exactly 1 customer with email "test1@example.com"

    Examples:
      | email             | note                    |
      | test1@example.com | same email              |
      | TEST1@EXAMPLE.COM | same email in uppercase |

  @TC-REG-04 @negative
  Scenario Outline: Reject registration when a required field is empty
    When I try to register with email "<email>" and an empty "<field>" field
    Then I should see the error "<message>"
    And the database should contain 0 customers with email "<email>"

    Examples:
      | field      | email                  | message                                         |
      | First Name | nofirst@example.com    | First Name must be between 1 and 32 characters! |
      | Last Name  | nolast@example.com     | Last Name must be between 1 and 32 characters!  |
      | E-Mail     |                        | E-Mail Address does not appear to be valid!     |
      | Password   | nopassword@example.com | Password must be between 6 and 40 characters!   |

  @TC-REG-05 @negative
  Scenario: Reject an invalid email address
    When I try to register with email "sara.example.com" and otherwise valid data
    Then I should see an error on the "E-Mail" field
    And the database should contain 0 customers with email "sara.example.com"

  @TC-REG-06 @boundary
  Scenario Outline: Check the password length limits (6 to 40 characters)
    Given no customer exists in the database with email "<email>"
    When I try to register with email "<email>" and a password of <length> characters
    Then the registration should be "<result>"
    And the database should contain <count> customers with email "<email>"

    Examples:
      | length | email              | result   | count |
      | 5      | pass5@example.com  | rejected | 0     |
      | 6      | pass6@example.com  | accepted | 1     |
      | 40     | pass40@example.com | accepted | 1     |
      | 41     | pass41@example.com | rejected | 0     |

  @TC-REG-07 @negative
  Scenario: Reject registration without accepting the Privacy Policy
    When I try to register with email "nopolicy@example.com" without accepting the Privacy Policy
    Then I should see the error "Warning: You must agree to the Privacy Policy!"
    And the database should contain 0 customers with email "nopolicy@example.com"
