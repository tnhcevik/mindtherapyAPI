Feature: Terapist icin OAuth hata isleyici
  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') {email:'jotepa7669@wacold.com',password:'Asd1234.'};
    * def authToken = 'Bearer '+myToken.Token

  Scenario:OAuth hatalarını ele alır ve ön yüze yönlendirir.
    * url baseURL
    * path 'therapists/search'
    * header Authorization =  authToken
    * method get
    * print response
    * status 200
    * match response.therapists[0].education[0].school == 'istanbul üni'
    * match response.therapists[1].education[0].school == 'Istanbul University'
    * match response.therapists[2].education[0].school == 'seelcuk uni'







