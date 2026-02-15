Feature:
  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') { email: 'mr.prlk@gmail.com', password: 'Emre12345.' }
    * def authToken = 'Bearer ' + myToken.Token


  Scenario:Get All Therapists
    * url baseURL
    * path 'Packages'
    * header Authorization =  authToken
    * method get
    * match response[2]._id == '697beec90c82966138d81935'