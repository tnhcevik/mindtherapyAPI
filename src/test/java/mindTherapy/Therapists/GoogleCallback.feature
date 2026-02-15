Feature: Terapist google callback girisi

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') {email:'jotepa7669@wacold.com',password:'Asd1234.'};
    * def authToken = 'Bearer '+myToken.Token

  Scenario:Terapist Google geri arama sayfasina yonlendirir.
    * url baseURL
    * path 'therapists/auth/google/callback'
    * header Authorization =  authToken
    * method get
    * print response
    * status 500
    * match response.message == 'Unknown authentication strategy \"google-therapist\"'
