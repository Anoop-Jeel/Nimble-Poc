@api
@books_complex_posts
Feature: FakeRestAPI - Books complex POST payloads

  Scenario: create multiple books with complex JSON payloads
    # First complex JSON using static values
    compose a post request to "https://fakerestapi.azurewebsites.net/api/v1/Books" with headers
      | Content-Type | application/json |
      | Accept       | application/json |
    with the below JSON request
      """
      {
        "id": 8001,
        "title": "Complex Nimble Book 1",
        "description": "First complex payload with long description and special characters !@#$%^&*()",
        "pageCount": 456,
        "excerpt": "This is a long excerpt used to validate handling of bigger JSON strings in Nimble.",
        "publishDate": "2025-05-01T10:15:30.000Z"
      }
      """
    execute and save the response as "complexBook1"

    check that response {complexBook1} has "200" as status code
    check that API response {complexBook1} contains "8001" at "$.id"
    check that API response {complexBook1} contains "Complex Nimble Book 1" at "$.title"

    # Second complex JSON using a generated id and system date variable
    generate "[8-9][0-9]{3}" and save it as "complexBookId2"
    compose a post request to "https://fakerestapi.azurewebsites.net/api/v1/Books" with headers
      | Content-Type | application/json |
      | Accept       | application/json |
    with the below JSON request
      """
      {
        "id": {complexBookId2},
        "title": "Complex Nimble Book 2",
        "description": "Second complex payload using Nimble variables for id and publish date.",
        "pageCount": 789,
        "excerpt": "Validating that Nimble can substitute variables inside complex JSON bodies.",
        "publishDate": "2025-03-20T00:00:00.000Z"
      }
      """
    execute and save the response as "complexBook2"

    check that response {complexBook2} has "200" as status code
    check that API response {complexBook2} contains "{complexBookId2}" at "$.id"
    check that API response {complexBook2} contains "Complex Nimble Book 2" at "$.title"

    # Third complex JSON mixing different numeric and string fields
    generate "[9][0-9]{3}" and save it as "complexBookId3"
    compose a post request to "https://fakerestapi.azurewebsites.net/api/v1/Books" with headers
      | Content-Type | application/json |
      | Accept       | application/json |
    with the below JSON request
      """
      {
        "id": {complexBookId3},
        "title": "Complex Nimble Book 3 - Large Text",
        "description": "Third payload with a large text block to stress JSON parsing and transmission in Nimble.",
        "pageCount": 1024,
        "excerpt": "Line1: Lorem ipsum dolor sit amet, consectetur adipiscing elit. Line2: Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
        "publishDate": "2026-01-01T23:59:59.999Z"
      }
      """
    execute and save the response as "complexBook3"

    check that response {complexBook3} has "200" as status code
    check that API response {complexBook3} contains "{complexBookId3}" at "$.id"
    check that API response {complexBook3} contains "Complex Nimble Book 3 - Large Text" at "$.title"

