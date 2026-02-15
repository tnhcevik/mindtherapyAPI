Feature: Deactivate package by ID negative

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') { email: 'mr.prlk@gmail.com', password: 'Emre12345.' }
    * def authToken = 'Bearer ' + myToken.Token

  Scenario: Deactivate package by ID negative (Non-existent ID)
    * url baseURL
    * def nonExistentId = '123456789012345678901234'
    * path 'packages', nonExistentId
    * header Authorization = authToken
    * method delete
    * status 500
    * print response
    * match response.message == 'Package not found'