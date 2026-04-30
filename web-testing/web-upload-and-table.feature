@web
@testautomationpractice

Feature: Automation Testing Practice — file upload and table areas

  # Replace FILEPATH with a real file on your runner (e.g. a small .txt in test data).

  Scenario: Upload single file
    upload file "/path/to/your/sample.txt" to "input[type='file']"

  Scenario: Pagination table section is present
    scroll down until screen contains "Pagination Web Table"
    check that screen contains "ID" and continue

  Scenario: Tabs section
    scroll down until screen contains "Tabs"
    check that screen contains "Search results" and continue
