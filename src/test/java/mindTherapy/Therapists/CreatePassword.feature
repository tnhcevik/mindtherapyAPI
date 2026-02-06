Feature:

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') {email:'fmkaragoz@gmail.com',password:'Asd1234..'};
    * def authToken = 'Bearer '+myToken.Token

  Scenario:Get All Therapists
    * url baseURL
    * path 'therapists/forgot-password'
    * header Authorization =  authToken
    * def myBody = read('classpath:body/forgot-password.json')
    * request myBody
    * method post
    * match response.message == 'Password reset link sent to your email account'