@mobiletcios
@regression

Feature: Sauce Demo Mobile App — locked user

  # Optional Android run: duplicate file with @mobiletcandroid or copy scenario to android-smoke.

  Scenario: Locked user sees error after login attempt

    click "{el:menuButton}"
    wait 2 sec
    click "{el:loginButton}"

    click "{el:usernameField}"
    enter "alice@example.com (locked out)"

    click "{el:passwordField}"
    enter "10203040"

    click "{el:loginButtononLoginScreen}"

    wait 3 sec
    check that screen contains "locked out" and continue
