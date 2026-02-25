Feature: Get packages By ID Negative

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') { email: 'kubratankisi@gmail.com', password: 'Asd12345.' }
    * def authToken = 'Bearer ' + myToken.Token

  Scenario: Get package by ID (Negative)
    * url baseURL
    * def idJson = read('classpath:body/nonExistentId.json')
    * def id = idJson.id
    * path 'packages', id
    * header Authorization = authToken
    * method get
    * status 500
    * match response.message == '#present'