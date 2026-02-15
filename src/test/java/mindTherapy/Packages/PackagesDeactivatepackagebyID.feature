Feature: Deactivate package by ID

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') { email: 'mr.prlk@gmail.com', password: 'Emre12345.' }
    * def authToken = 'Bearer ' + myToken.Token

    Scenario: Deactivate package by ID
      * url baseURL
      * def id = '6991ab4e30da778aab981c5e'
      * path 'packages', id
      * header Authorization = authToken
      * header Content-Type = 'application/json'
      * def requestBody = read('classpath:body/delete.json')
      * request requestBody
      * method delete
      * status 200
      * print response
      * match response.message == 'Package has been deactivated'


