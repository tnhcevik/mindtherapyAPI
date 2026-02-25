Feature: Delete User - Nonexistent ID

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') { email: 'mr.prlk@gmail.com', password: 'Emre12345.' };
    * def authToken = 'Bearer ' + myToken.Token
    * def userId = '000000000000000000000000'

  Scenario: Delete user by non-existent id
    * url baseURL
    * path '/users', userId
    * header Authorization = authToken
    * method DELETE
    * print response
    * status 404
    * match response != null

