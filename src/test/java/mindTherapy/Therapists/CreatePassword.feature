Feature:Sifre sifirlama e-postasi gonder

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') {email:'jotepa7669@wacold.com',password:'Asd1234.'};
    * def authToken = 'Bearer '+myToken.Token

  Scenario:Sifre sifirlama e-postasi gonder
    * url baseURL
    * path 'therapists/forgot-password'
    * header Authorization =  authToken
    * def myBody = read('classpath:body/forgot-password.json')
    * request myBody
    * method post
    * print response
    * status 200
    * match response.message == 'Password reset link sent to your email account'
