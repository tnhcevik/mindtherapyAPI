Feature:Sifre sifirlama e-postasi gonder

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') {email:'jotepa7669@wacold.com',password:'Asd1234.'};
    * def authToken = 'Bearer '+myToken.Token

  Scenario:Sifre sifirlama e-postasi gonder
    * url baseURL
    * path 'therapists/forgot-password'
    * header Authorization =  authToken
    * def myBody = read('classpath:body/ForgotYanlısPass.json')
    * request myBody
    * method post
    * print response
    * status 404
    * match response.message == 'Therapist not found'