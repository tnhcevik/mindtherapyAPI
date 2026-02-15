Feature: Tum terapistleri bulun

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') {email:'jotepa7669@wacold.com',password:'Asd1234.'}
    * def authToken = 'Bearer '+myToken.Token

  Scenario: Tum terapistleri bulun
    * url baseURL
    * path 'therapists'
    * header Authorization =  authToken
    * method get
    * print response
    * status 200
    * match response[0].education[0]._id == '6908823e178a4ccc25601bad'
    * match response[0].name == 'Emre'
    * match response[2].education[0].school == 'istanbul üni'







