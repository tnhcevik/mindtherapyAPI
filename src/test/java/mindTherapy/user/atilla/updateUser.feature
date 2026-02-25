Feature:

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') { email: 'mr.prlk@gmail.com', password: 'Emre12345.' };
    * def authToken = 'Bearer '+myToken.Token

  Scenario:Update User number
    * url baseURL
    * path '/users'
    * header Authorization =  authToken
    * def myBody = read('classpath:body/update-user.json')
    * request myBody
    * method PUT
    * match response.user.contact.phoneNumber == '5551234567'
    * match response.user.contact.countryCode == '+90'