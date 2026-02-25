Feature: Delete User

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') { email: 'mr.prlk@gmail.com', password: 'Emre12345.' };
    * def authToken = 'Bearer ' + myToken.Token
    * def userId = '697ceb9df1ab7cc7b2ec40e8'

  Scenario: Delete user by id
    * url baseURL
    * path '/users', userId
    * header Authorization = authToken
    * method DELETE
    * status 200
    * match response.message == 'User deleted'
