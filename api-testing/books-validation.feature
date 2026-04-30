@api
@books_validation
Feature: FakeRestAPI - Books response validation

  Scenario: Validate structure and content of books list
    compose a get request to "https://fakerestapi.azurewebsites.net/api/v1/Books" with headers
      | Accept | application/json |
    execute and save the response as "booksList"

    check that response {booksList} has "200" as status code

    # Validate that at least one book exists
    check that API response {booksList} contains "id" at "$[0].id"
    check that API response {booksList} contains "title" at "$[0].title" and continue

  Scenario: Validate that book ids are numeric and titles non-empty
    compose a get request to "https://fakerestapi.azurewebsites.net/api/v1/Books" with headers
      | Accept | application/json |
    execute and save the response as "booksForValidation"
    check that response {booksForValidation} has "200" as status code

    # Check first book has numeric id and non-empty title
    check that API response {booksForValidation} contains "1" at "$[0].id" and continue
    check that API response {booksForValidation} contains "Book" at "$[0].title" and continue

