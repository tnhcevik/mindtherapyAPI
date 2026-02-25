Feature: Create a new package

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') { email: 'kubratankisi@gmail.com', password: 'Asd12345.' }
    * def authToken = 'Bearer ' + myToken.Token

  Scenario: Create package with empty name (negative)
    * url baseURL
    * path 'packages'
    * header Authorization = authToken
    * header Content-Type = 'application/json'
    * def requestBody = read('classpath:body/nameDenemenegative.json')
    * request requestBody
    * method post
    * status 500
    * match response.message contains 'name'

