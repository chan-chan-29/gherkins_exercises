Feature: GCASH - Send Money
  Scenario: Successful Send Money to other GCASH User
    Given the user is already logged in to GCASH App
    When the user selects "Send"
    And the user selects "Express Send"
    And the user enters a valid recipient mobile number
    And the user enters a valid amount
    And the user clicks "Next"
    And the user revalidates and confirms the transactions
    Then a "Success Transaction" receipt should be displayed
    And the GCASH Balance should be deducted by the sent amount

  Scenario: Send Money using QR code scanner
    Given the user is already logged in to GCASH App
    When the user scans a valid recipient QR code
    And the user enters a valid amount
    And the user clicks "Next"
    And the user revalidates and confirms the transactions
    Then a "Success Transaction" receipt should be displayed
    And the GCASH Balance should be deducted by the sent amount

  Scenario: Send Money by uploading a valid QR code
    Given the user is already logged in to GCASH App
    When the user upload a valid recipient QR code
    And the user enters a valid amount
    And the user clicks "Next"
    And the user revalidates and confirms the transactions
    Then a "Success Transaction" receipt should be displayed
    And the GCASH Balance should be deducted by the sent amount

  Scenario: Send money with insufficient balance
    Given the user is already logged in to GCASH App
    When the user selects "Send"
    And the user selects "Express Send"
    And the user enters a valid recipient mobile number
    And the user enters an amount greater than available balance
    Then an error message "You do not have enough balance" should be displayed
    And the user can't proceed to the transaction

  Scenario: Send money to Invalid mobile number
    Given the user is already logged in to GCASH App
    When the user selects "Send"
    And the user selects "Express Send"
    And the user enters an invalid recipient mobile number
    Then an error message "Sorry! You can't send to a non-GCash user." should be displayed
    And the user can't proceed to the transaction

  Scenario: Send Money by scanning invalid QR code
    Given the user is already logged in to GCASH App
    When the user scans an invalid recipient QR code
    Then an error message "Code is not Valid" should be displayed
    And the user can't proceed to the transaction

  Scenario: Send Money by uploading an invalid QR code
    Given the user is already logged in to GCASH App
    When the user upload an invalid recipient QR code
    Then an error message "Code is not Valid" should be displayed
    And the user can't proceed to the transaction