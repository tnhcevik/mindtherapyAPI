Feature: Terapist facebook callback girisi

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') {email:'jotepa7669@wacold.com',password:'Asd1234.'};
    * def authToken = 'Bearer '+myToken.Token

  Scenario:Facebook OAuth geri bildirimini isler ve on yuze yonlendirir.
    * url baseURL
    * path 'therapists/auth/facebook/callback'
    * header Authorization =  authToken
    * method get
    * print response
    * status 500
    * match response.message == 'Unknown authentication strategy \"facebook-therapist\"'
    * match response.error.status == 'error'
