@api
@books_crud
Feature: FakeRestAPI - Books CRUD

  Background:
    compose a get request to "https://fakerestapi.azurewebsites.net/api/v1/Books" with headers
      | Accept | application/json |
    execute and save the response as "allBooks"
    check that response {allBooks} has "200" as status code

  Scenario: Create a new book and verify it via GET
    compose a post request to "https://fakerestapi.azurewebsites.net/api/v1/Books" with headers
      | Content-Type | application/json |
      | Accept       | application/json |
    generate "[0-9]{4}" and save it as "randomBookId"
    with the below JSON request
      """
      {
        "id": {randomBookId},
        "title": "Nimble Test Book",
        "description": "Created by Nimble API test",
        "pageCount": 321,
        "excerpt": "Sample excerpt for Nimble test",
        "publishDate": "2025-01-01T00:00:00.000Z"
      }
      """
    execute and save the response as "createdBook"

    check that response {createdBook} has "200" as status code
    check that API response {createdBook} contains "Nimble Test Book" at "$.title"

    # Verify via GET by id
    compose a get request to "https://fakerestapi.azurewebsites.net/api/v1/Books/{randomBookId}" with headers
      | Accept | application/json |
    execute and save the response as "fetchedBook"
    check that response {fetchedBook} has "200" as status code
    check that API response {fetchedBook} contains "Nimble Test Book" at "$.title"

  Scenario: Update an existing book and validate changes
    # Precondition: ensure a known book exists (id 1)
    compose a get request to "https://fakerestapi.azurewebsites.net/api/v1/Books/1" with headers
      | Accept | application/json |
    execute and save the response as "existingBook1"
    check that response {existingBook1} has "200" as status code

    # Update book 1
    compose a put request to "https://fakerestapi.azurewebsites.net/api/v1/Books/1" with headers
      | Content-Type | application/json |
      | Accept       | application/json |
    with the below JSON request
      """
      {
        "id": 1,
        "title": "Updated Book 1 Title",
        "description": "Updated by Nimble test",
        "pageCount": 200,
        "excerpt": "Updated excerpt",
        "publishDate": "2025-02-01T00:00:00.000Z"
      }
      """
    execute and save the response as "updatedBook1"

    check that response {updatedBook1} has "200" as status code
    check that API response {updatedBook1} contains "1" at "$.id"
    check that API response {updatedBook1} contains "Updated Book 1 Title" at "$.title"

    # Validate via GET
    compose a get request to "https://fakerestapi.azurewebsites.net/api/v1/Books/1" with headers
      | Accept | application/json |
    execute and save the response as "fetchedUpdatedBook1"
    check that response {fetchedUpdatedBook1} has "200" as status code
    check that API response {fetchedUpdatedBook1} contains "Updated Book 1 Title" at "$.title"

  Scenario: Delete a book and verify 404 on subsequent GET
    # Create a disposable book to delete
    compose a post request to "https://fakerestapi.azurewebsites.net/api/v1/Books" with headers
      | Content-Type | application/json |
      | Accept       | application/json |
    generate "[0-9]{4}" and save it as "deleteBookId"
    with the below JSON request
      """
      {
        "id": {deleteBookId},
        "title": "Book To Delete",
        "description": "To be deleted by test",
        "pageCount": 111,
        "excerpt": "To delete",
        "publishDate": "2025-01-02T00:00:00.000Z"
      }
      """
    execute and save the response as "bookToDelete"
    check that response {bookToDelete} has "200" as status code

    # Delete the book
    compose a delete request to "https://fakerestapi.azurewebsites.net/api/v1/Books/{deleteBookId}" with headers
      | Accept | application/json |
    execute and save the response as "deleteBookResponse"
    check that response {deleteBookResponse} has "200" as status code

    # Verify 404 (or non-200) when fetching deleted book
    compose a get request to "https://fakerestapi.azurewebsites.net/api/v1/Books/{deleteBookId}" with headers
      | Accept | application/json |
    execute and save the response as "getDeletedBook"
    check that response {getDeletedBook} has "404" as status code and continue

