Feature: Update package by ID Negative

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') { email: 'mr.prlk@gmail.com', password: 'Emre12345.' }
    * def authToken = 'Bearer ' + myToken.Token

  Scenario: Update package with non-existent ID (Negative)
    * url baseURL
    * def nonExistentId = '000000000000000000000000'
    * path 'packages', nonExistentId
    * header Authorization = authToken
    * header Content-Type = 'application/json'
    * def requestBody = read('classpath:body/update.json')
    * request requestBody
    * method put
    * status 500
    * print response
