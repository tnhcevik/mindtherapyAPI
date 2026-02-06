Feature: Get All Users

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') {email:'ecekamusic@gmail.com',password:'Password1234!'};
    * def authToken = 'Bearer '+myToken.Token

  Scenario: Get All Users-Basarili
    * url baseURL
    * path 'users/current-user'
    * header Authorization =  authToken
    * method get
    * status 200
    * match response.user.name == 'James'
    * match response.user.contact.phoneNumber == '919234567987231'