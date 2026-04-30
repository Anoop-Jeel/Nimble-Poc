@web
@regression
@testautomationpractice

Feature: Automation Testing Practice — complex dynamic UI patterns

  # Site: https://testautomationpractice.blogspot.com/
  # Patterns: variables, Nth match, scroll, hover, drag/drop, conditional blocks.
  # Form inputs use placeholders (Enter Name / Enter EMail); do not use into "Name" — that matches the <label>, not <input id="name">.

  Scenario: Dynamic data — generate random name and reuse in form
    generate "[a-zA-Z]{5}" and save it as "dynamicName"
    enter "{dynamicName}" into "Enter Name"
    enter "nimble.dynamic@example.com" into "Enter EMail"
    check that screen contains "{dynamicName}" and continue

  Scenario: Multiple similar controls — Nth occurrence
    click on the 2nd "Red"
    click on the 1st "Green"

  Scenario: Scroll until dynamic or off-screen content
    scroll down until screen contains "Dynamic Web Table"
    scroll down until screen contains "Pagination Web Table"

  Scenario: Relative click — open hover menu then pick sub-item
    hover over "Point Me"
    wait 2 sec
    click "Mobiles"

  Scenario: Double-click to copy field value
    click on the element with id as "field1"
    enter "Source text"
    double click "Copy Text"
    wait 2 sec
    check that screen contains "Field2" and continue

  Scenario: Drag and drop between zones
    drag "Drag me to my target" and drop it on "Drop here"

  Scenario: Interact with slider
    slide the "Price range" slider

  # Conditional execution: use when a cached variable must drive the next steps, e.g.:
  # if "statusVar" "Equals" "success" ... endif
  # (Keep conditions deterministic; avoid random values in the condition.)

  # Native JS alerts (e.g. click "Simple Alert" on this page) are NOT included here:
  # Nimble + Playwright can register a dialog handler that auto-accepts; a second accept
  # then throws "Cannot accept dialog which is already handled!". If you need alert tests,
  # adjust Viom/Nimble hooks so only one handler dismisses dialogs, or use a custom step.
