Feature: Create a new package

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') { email: 'kubratankisi@gmail.com', password: 'Asd12345.' }
    * def authToken = 'Bearer ' + myToken.Token

  Scenario: Create a new package
    * url baseURL
    * path 'packages'
    * header Authorization = authToken
    * header Content-Type = 'application/json'
    * def requestBody = read('classpath:body/nameDeneme.json')
    * request requestBody
    * method post
    * status 201
    * match response.name == 'deneme1'
