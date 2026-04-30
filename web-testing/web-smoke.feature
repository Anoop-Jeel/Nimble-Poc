@web
@smoke
@testautomationpractice

Feature: Automation Testing Practice — smoke (form + static table)

  # Base URL: https://testautomationpractice.blogspot.com/
  # Open this URL in your web profile / hooks before the scenario runs.
  # Labels say for="textbox" but inputs use id=name|email|phone — use placeholders or id clicks so Nimble fills real inputs, not <label>.

  Scenario: Page loads and hero heading is visible
    wait 3 sec
    check that screen contains "Automation Testing Practice"

  Scenario: Fill form with static values
    enter "Nimble User" into "Enter Name"
    enter "nimble.user@example.com" into "Enter EMail"
    enter "5551234567" into "Enter Phone"
    click on the element with id as "textarea"
    enter "123 Test Street"

  Scenario: Choose gender and weekday
    click "Male"
    click "Monday"

  Scenario: Select country from list
    click "United States"

  Scenario: Static web table — verify known book row
    check that screen contains "Learn Selenium"
    check that screen contains "Amit"
    check that screen contains "300"

  Scenario: Click dynamic START button
    click "START"
