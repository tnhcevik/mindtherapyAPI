Feature: Deactivate package by ID dynamically

  Scenario: Create and Deactivate Package
    # 1. Token Alma İşlemi
    * def myToken = call read('classpath:caller/tokenCall.feature') { email: 'kubratankisi@gmail.com', password: 'Asd12345.' }
    * def authToken = 'Bearer ' + myToken.Token
    * url baseURL
    * path 'packages'
    * header Authorization = authToken
    * header Content-Type = 'application/json'
    * def createBody = read('classpath:body/nameDeneme.json')
    * request createBody
    * method post
    * status 201
    * print 'Created Package:', response
    * def id = response._id
    * print 'Package ID to be deactivated:', id
    * path 'packages', id
    * header Authorization = authToken
    * header Content-Type = 'application/json'
    * def deleteBody = read('classpath:body/delete.json')
    * request deleteBody
    * method delete
    * status 200
    * match response.message == 'Package has been deactivated'