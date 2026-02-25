Feature: Update User - Invalid Phone

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') { email: 'mr.prlk@gmail.com', password: 'Emre12345.' };
    * def authToken = 'Bearer '+myToken.Token

  Scenario: Update User with invalid phone format
    * url baseURL
    * path '/users'
    * header Authorization =  authToken
    * def myBody = read('classpath:body/update-user.json')
    * set myBody.contact.phoneNumber = 'invalidPhone'
    * request myBody
    * method PUT
    * print response
    * status 400
    * match response != null
