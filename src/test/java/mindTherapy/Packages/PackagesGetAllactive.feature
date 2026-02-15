Feature: Get all active packages

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') { email: 'mr.prlk@gmail.com', password: 'Emre12345.' }
    * def authToken = 'Bearer ' + myToken.Token

  Scenario: Get all active packages
    * url baseURL
    * path 'packages'
    * header Authorization = authToken
    * method get
    * status 200
    * print response
    * match response[0]._id == '6991f83030da778aab9824cb'