Feature: Get Current User - Unauthorized


  Scenario: Get Current User - Invalid Token
    * match response != null
    * status 401
    * print response
    * method get
    * header Authorization = 'Bearer invalid.token.value'
    * path 'users/current-user'
    * url baseURL
    * match response.message == 'Please login to access this resource'

