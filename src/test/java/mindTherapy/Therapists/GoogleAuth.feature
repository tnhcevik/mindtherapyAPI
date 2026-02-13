Feature: Terapist google OAUTH girisi
  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') {email:'jotepa7669@wacold.com',password:'Asd1234.'};
    * def authToken = 'Bearer '+myToken.Token

  Scenario:Terapist Google OAuth giris sayfasina yonlendirir.
    * url baseURL
    * path 'therapists/auth/google'
    * header Authorization =  authToken
    * method get
    * print response
    * status 500
    * match response.message == 'Unknown authentication strategy \"google-therapist\"'
