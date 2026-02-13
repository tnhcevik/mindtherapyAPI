Feature: Stripe hesabını sil
  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') {email:'jotepa7669@wacold.com',password:'Asd1234.'};
    * def authToken = 'Bearer '+myToken.Token

  Scenario:Terapistin Stripe Connect hesabını siler ve ödeme özelliklerini devre dışı bırakır.
    * url baseURL
    * path 'therapists/stripe/account'
    * header Authorization =  authToken
    * method delete
    * print response
    * status 404
    * match response.message == 'Stripe account not found'
