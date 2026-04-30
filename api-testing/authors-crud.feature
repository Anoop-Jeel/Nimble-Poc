@api
@authors_crud
Feature: FakeRestAPI - Authors CRUD

  Scenario: Create an author and verify via GET
    compose a post request to "https://fakerestapi.azurewebsites.net/api/v1/Authors" with headers
      | Content-Type | application/json |
      | Accept       | application/json |
    generate "[0-9]{4}" and save it as "authorId"
    with the below JSON request
      """
      {
        "id": {authorId},
        "idBook": 1,
        "firstName": "Nimble",
        "lastName": "Author"
      }
      """
    execute and save the response as "createdAuthor"

    check that response {createdAuthor} has "200" as status code
    check that API response {createdAuthor} contains "{authorId}" at "$.id"
    check that API response {createdAuthor} contains "Nimble" at "$.firstName"

    # Verify via GET by id
    compose a get request to "https://fakerestapi.azurewebsites.net/api/v1/Authors/{authorId}" with headers
      | Accept | application/json |
    execute and save the response as "fetchedAuthor"
    check that response {fetchedAuthor} has "200" as status code
    check that API response {fetchedAuthor} contains "Nimble" at "$.firstName"

  Scenario: Update an author and validate
    compose a post request to "https://fakerestapi.azurewebsites.net/api/v1/Authors" with headers
      | Content-Type | application/json |
      | Accept       | application/json |
    generate "[0-9]{4}" and save it as "updateAuthorId"
    with the below JSON request
      """
      {
        "id": {updateAuthorId},
        "idBook": 1,
        "firstName": "Initial",
        "lastName": "Author"
      }
      """
    execute and save the response as "authorForUpdate"
    check that response {authorForUpdate} has "200" as status code

    # Update the author
    compose a put request to "https://fakerestapi.azurewebsites.net/api/v1/Authors/{updateAuthorId}" with headers
      | Content-Type | application/json |
      | Accept       | application/json |
    with the below JSON request
      """
      {
        "id": {updateAuthorId},
        "idBook": 1,
        "firstName": "Updated",
        "lastName": "Author"
      }
      """
    execute and save the response as "updatedAuthor"
    check that response {updatedAuthor} has "200" as status code
    check that API response {updatedAuthor} contains "Updated" at "$.firstName"

  Scenario: Delete an author and expect 404
    compose a post request to "https://fakerestapi.azurewebsites.net/api/v1/Authors" with headers
      | Content-Type | application/json |
      | Accept       | application/json |
    generate "[0-9]{4}" and save it as "deleteAuthorId"
    with the below JSON request
      """
      {
        "id": {deleteAuthorId},
        "idBook": 1,
        "firstName": "Delete",
        "lastName": "Me"
      }
      """
    execute and save the response as "authorToDelete"
    check that response {authorToDelete} has "200" as status code

    compose a delete request to "https://fakerestapi.azurewebsites.net/api/v1/Authors/{deleteAuthorId}" with headers
      | Accept | application/json |
    execute and save the response as "deleteAuthorResponse"
    check that response {deleteAuthorResponse} has "200" as status code

    compose a get request to "https://fakerestapi.azurewebsites.net/api/v1/Authors/{deleteAuthorId}" with headers
      | Accept | application/json |
    execute and save the response as "getDeletedAuthor"
    check that response {getDeletedAuthor} has "404" as status code and continue

