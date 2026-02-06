Feature: Get User Data for the Current User
  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') {email:'fmkaragoz@gmail.com',password:'Asd1234.'};
    * def authToken = 'Bearer '+myToken.Token

  Scenario:Get User Data
    * url baseURL
    * path 'therapists/current-user'
    * header Authorization =  authToken
    * method get
    * print response
