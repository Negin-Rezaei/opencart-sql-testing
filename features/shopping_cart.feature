@cart
Feature: Add products to the shopping cart
  As a customer of the online shop
  I want to add products to my cart
  So that I can buy the quantity I need

  # Each scenario is checked twice: on the page (UI) and in the oc_cart table (SQL).

  Background:
    Given I am logged in as "test1@example.com"
    And my shopping cart is empty
    And I am on the "iPhone" product page

  @TC-CART-01 @smoke @positive
  Scenario: Add a product with a valid quantity
    When I set the quantity to "2"
    And I click "Add to Cart"
    Then I should see the message "Success: You have added iPhone to your shopping cart!"
    And the shopping cart should show 2 items of "iPhone"
    And the database should contain 1 cart row for "iPhone" with quantity 2

  @TC-CART-02 @negative @boundary
  Scenario Outline: Reject a quantity lower than 1
    When I set the quantity to "<quantity>"
    And I click "Add to Cart"
    Then I should not see a success message
    And I should see an error about the quantity
    And the database should contain 0 cart rows with a quantity lower than 1

    Examples:
      | quantity | note                 |
      | 0        | just below the limit |
      | -5       | negative number      |

  @TC-CART-03 @calculation
  Scenario Outline: The product line total matches the cart total
    # iPhone has a 20% VAT and a fixed Eco Tax of $2.00.
    # No other product, coupon or shipping cost is in the cart.
    When I add "iPhone" to the cart with quantity "<quantity>"
    And I open the shopping cart page
    Then the line total of "iPhone" should be equal to the cart "Total"
    And the database should contain 1 cart row for "iPhone" with quantity <quantity>

    Examples:
      | quantity |
      | 1        |
      | 2        |
      | 5        |
