Feature:Get packages By ID
  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') { email: 'mr.prlk@gmail.com', password: 'Emre12345.' }
    * def authToken = 'Bearer ' + myToken.Token

Scenario:Get packages By ID
  * url baseURL
  * path 'packages'
  * def id = '6991ab4e30da778aab981c5e'
  * header Authorization = authToken
  * method get
  * status 200
  * print response


