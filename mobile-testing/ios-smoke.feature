@mobiletcios
@smoke

Feature: Sauce Demo Mobile App — iOS smoke

  # Map {el:...} names in Viom Studio Element Library to match captured controls.
  # Password for MDA demo users is typically 10203040 (align with your environment).

  Scenario: Login and add product to cart

    # Navigate to login screen
    click "{el:menuButton}"
    wait 2 sec
    click "{el:loginButton}"

    # Login flow
    click "{el:usernameField}"
    enter "bod@example.com"

    click "{el:passwordField}"
    enter "10203040"

    click "{el:loginButtononLoginScreen}"

    # Validate login success
    check that screen contains "Products"

    # Select product
    click "Sauce Labs Backpack"

    # Add to cart
    click "Add to Cart"

    # Validate cart count
    check that screen contains "1"
