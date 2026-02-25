Feature: Get all active packages

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') { email: 'kubratankisi@gmail.com', password: 'Asd12345.' }
    * def authToken = 'Bearer ' + myToken.Token

  Scenario: Get all active packages
    * url baseURL
    * path 'packages'
    * header Authorization = authToken
    * method get
    * status 200
    * match response == '#[]'
    * match response[0]._id == '#present'
    * match response[0].isActive == true