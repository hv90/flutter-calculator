Feature: Basic arithmetic calculator
  As someone doing quick math
  I want to type an expression and evaluate it
  So that I get a correct result, respecting operator precedence

  # These scenarios are the behaviour we agree on FIRST (BDD).
  # They are verified by the tests under test/ (TDD), which in turn drove the
  # implementation under lib/ (development). The Suthraya article walks through
  # this feature file, then the tests, then the code, in that order.

  Scenario: Adding two numbers
    Given the calculator is open
    When I enter "7 + 3"
    And I press equals
    Then the result is "10"

  Scenario: Operator precedence is respected
    Given the calculator is open
    When I enter "3 + 4 x 2"
    And I press equals
    Then the result is "11"

  Scenario: Dividing produces a decimal
    Given the calculator is open
    When I enter "9 / 2"
    And I press equals
    Then the result is "4.5"

  Scenario: Clearing resets the display
    Given the calculator is open
    When I enter "9"
    And I press equals
    And I press clear
    Then the display shows "0"

  Scenario: An invalid expression shows an error
    Given the calculator is open
    When I enter "7 +"
    And I press equals
    Then the result is "Error"
