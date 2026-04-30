@mobiletcandroid
@smoke

Feature: Sauce Demo Mobile App — Android smoke

  # Same flow as iOS; point {el:...} entries at Android captures in Element Library.
  # Use @mobiletcandroid only if your runner expects it — otherwise match your real tag.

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
