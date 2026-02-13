Feature: Mevcut kullaniciya ait kullanıcı verilerini alın
  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') {email:'jotepa7669@wacold.com',password:'Asd1234.'};
    * def authToken = 'Bearer '+myToken.Token

  Scenario:OAuth hatalarını ele alır ve ön yüze yönlendirir.
    * url baseURL
    * path 'therapists/current-user'
    * header Authorization =  authToken
    * method get
    * print response
    * match response.message == 'Therapist not found'

