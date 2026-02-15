Feature: Update package by ID

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') { email: 'mr.prlk@gmail.com', password: 'Emre12345.' }
    * def authToken = 'Bearer ' + myToken.Token

  Scenario: Update package by ID
    * url baseURL
    * def id = '6991ab4e30da778aab981c5e'
    * path 'packages', id
    * header Authorization = authToken
    * header Content-Type = 'application/json'
    * def requestBody = read('classpath:body/update.json')
    * request requestBody
    * method put
    * status 200
    * print response