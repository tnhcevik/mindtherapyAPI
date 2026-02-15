Feature: Stripe hesabini sil

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') {email:'jotepa7669@wacold.com',password:'Asd1234.'};
    * def authToken = 'Bearer '+myToken.Token

  Scenario:Terapistin Stripe Connect hesabini siler ve odeme ozelliklerini devre disi birakir.
    * url baseURL
    * path 'therapists/stripe/account'
    * header Authorization =  authToken
    * method delete
    * print response
    * status 404
    * match response.message == 'Stripe account not found'
    * match response.error.status == 'error'