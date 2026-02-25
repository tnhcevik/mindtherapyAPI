Feature: Update package by ID Negative

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') { email: 'kubratankisi@gmail.com', password: 'Asd12345.' }
    * def authToken = 'Bearer ' + myToken.Token

  Scenario: Update package with non-existent ID (Negative)
    * url baseURL
    * def idJson = read('classpath:body/nonExistentId.json')
    * def nonExistentId = idJson.id
    * path 'packages', nonExistentId
    * header Authorization = authToken
    * header Content-Type = 'application/json'
    * def requestBody = read('classpath:body/update.json')
    * request requestBody
    * method put
    * status 500
    * match response.message == '#present'