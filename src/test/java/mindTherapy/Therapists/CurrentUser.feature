Feature: Mevcut kullaniciya ait kullanici verilerini alin

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') {email:'jotepa7669@wacold.com',password:'Asd1234.'};
    * def authToken = 'Bearer '+myToken.Token

  Scenario:OAuth hatalarini ele alir ve on yuze yonlendirir.
    * url baseURL
    * path 'therapists/current-user'
    * header Authorization =  authToken
    * method get
    * print response
    * status 404
    * match response.message == 'Therapist not found'
    * match response.error.status == 'error'

