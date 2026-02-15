Feature:Tum terapistlere ulasin

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') {email:'jotepa7669@wacold.com',password:'Asd1234.'};
    * def authToken = 'Bearer '+myToken.Token

  Scenario:Tum terapistlere ulasin
    * url baseURL
    * path 'therapists'
    * header Authorization =  authToken
    * method get
    * print response
    * status 200
    * match  response[0].therapistPayment == '69283432035a8e06b8afb76d'
    * match response[0].education[0].school == 'seelcuk uni'
    * match response[0].education[0]._id == '6908823e178a4ccc25601bad'
