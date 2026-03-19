Feature: GCash Login
  Scenario: Successful Registration in GCASH
    Given the user is on registration page in GCASH App
    When the user enters a valid mobile number
    And the user receives and enter valid OTP
    And the user create and enter a valid MPIN
    And the user re-enters the created MPIN
    Then GCASH App should displayed successful registration
    And the user should be able to login

  Scenario: Successful login with valid Registered Mobile Number and MPIN
    Given the GCASH App is open
    When the user enters a valid registered mobile number
    And the user enters a valid MPIN
    Then the user should be logged in successfully
    And the GCash dashboard should be displayed

  Scenario: Login with valid Registered Mobile Number and incorrect MPIN
    Given the GCASH App is open
    When the user enters a valid registered mobile number
    And the user enters an incorrect MPIN
    Then the error message "Incorrect MPIN" should be displayed
    And the user should be asked to re-enter MPIN

  Scenario: Login with Unregistered Mobile Number
    Given the GCASH App is open
    When the user enters an unregistered mobile number
    Then the error message "Mobile number not registered" should be displayed
    And the user should be asked to registered the mobile number