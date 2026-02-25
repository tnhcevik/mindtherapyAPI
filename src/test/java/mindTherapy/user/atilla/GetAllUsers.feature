Feature: Get All Users

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') { email: 'mr.prlk@gmail.com', password: 'Emre12345.' };
    * def authToken = 'Bearer '+myToken.Token

  Scenario: Get All Users-Basarili
    * url baseURL
    * path 'users/current-user'
    * header Authorization =  authToken
    * method get
    * status 200
    * match response.user.name == 'Emre'
    * match response.user.contact.phoneNumber == '5327372688'