@api
@activities_negative
Feature: FakeRestAPI - Activities negative and edge cases

  Scenario: Get activity with invalid id returns 404
    compose a get request to "https://fakerestapi.azurewebsites.net/api/v1/Activities/999999" with headers
      | Accept | application/json |
    execute and save the response as "missingActivity"

    check that response {missingActivity} has "404" as status code

  Scenario: Create activity with missing required fields should fail
    compose a post request to "https://fakerestapi.azurewebsites.net/api/v1/Activities" with headers
      | Content-Type | application/json |
      | Accept       | application/json |
    with the below JSON request
      """
      {
        "id": 0
      }
      """
    execute and save the response as "invalidActivityCreate"

    check that response {invalidActivityCreate} has "400" as status code and continue

