@mobiletcios
@mobiletcandroid
@smoke

Feature: Sauce Demo Mobile App — shared flow (tag the run for one OS at a time)

  # Run with @mobiletcios OR @mobiletcandroid, not both, unless your suite supports multi-app.

  Scenario: Login and add product to cart

    click "{el:menuButton}"
    wait 2 sec
    click "{el:loginButton}"

    click "{el:usernameField}"
    enter "bod@example.com"

    click "{el:passwordField}"
    enter "10203040"

    click "{el:loginButtononLoginScreen}"

    check that screen contains "Products"

    click "Sauce Labs Backpack"

    click "Add to Cart"

    check that screen contains "1"
