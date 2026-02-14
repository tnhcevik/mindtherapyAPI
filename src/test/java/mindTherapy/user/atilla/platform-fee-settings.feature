Feature: Get Platform Fee Settings

Background:
  * def myToken = call read('classpath:caller/tokenCall.feature') { email: 'mr.prlk@gmail.com', password: 'Emre12345.' }
  * def authToken = 'Bearer ' + myToken.Token
  * url baseURL

Scenario: Get Platform Fee Settings - Basarili
  * path 'payments', 'platform-fee-settings'
  * header Authorization = authToken
  * method get
  * status 200

  * match response.success == true
  * match response.platformFeePercentage == '#number'
  * match response.currency == '#string'
