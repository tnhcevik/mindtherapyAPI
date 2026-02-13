Feature: terapist Id
  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') {email:'jotepa7669@wacold.com',password:'Asd1234.'};
    * def authToken = 'Bearer '+myToken.Token

  Scenario: terapist Id sorgu

    * url baseURL
    * path 'therapists'
    * header Authorization =  authToken
    * method get
    * print response





