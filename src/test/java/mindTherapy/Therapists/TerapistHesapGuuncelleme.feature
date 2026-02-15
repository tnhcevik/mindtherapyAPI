Feature: Terapist Hesabi Guncellemesi

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') {email:'jotepa7669@wacold.com',password:'Asd1234.'}
    * def authToken = 'Bearer '+myToken.Token

  Scenario:Terapist Hesabi Guncellemesi
    * url baseURL
    * path 'therapists/stripe/update-account'
    * header Authorization = authToken
    * def requestBody = read('classpath:body/Guncelleme.json')
    * request requestBody
    * method put
    * status 404
    * print response
    * match response.error.status == 'error'
    * match response.message == 'Stripe account not found'



