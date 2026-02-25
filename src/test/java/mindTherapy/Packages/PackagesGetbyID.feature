Feature: Get packages By ID

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') { email: 'kubratankisi@gmail.com', password: 'Asd12345.' }
    * def authToken = 'Bearer ' + myToken.Token
    * url baseURL

  Scenario: Create package  GetBy ID
    * path 'packages'
    * header Authorization = authToken
    * header Content-Type = 'application/json'
    * def packageBody = read('classpath:body/nameDeneme.json')
    * request packageBody
    * method post
    * status 201
    * def id = response._id
    * path 'packages', id
    * header Authorization = authToken
    * method get
    * status 200
    * match response._id == id
    * match response.name == packageBody.name
    * match response.appType == packageBody.appType