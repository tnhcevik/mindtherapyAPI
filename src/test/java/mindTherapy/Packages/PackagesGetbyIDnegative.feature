Feature: Get packages By ID Negative

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') { email: 'mr.prlk@gmail.com', password: 'Emre12345.' }
    * def authToken = 'Bearer ' + myToken.Token

  Scenario: Get package by non-existent ID (Negative)
    * url baseURL
    * def id = '000000000000000000000000'
    * path 'packages', id
    
    * header Authorization = authToken
    * method get
    * status 500
    * print response
