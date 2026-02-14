Feature: Sign Up User - Negative

  Scenario: Sign Up User - Missing Password
    * url baseURL
    * path '/users/signup'
    * def myBody = read('classpath:body/signUp-User.json')
    * remove myBody.password
    * request myBody
    * method post
    * print response
    * status 400
    * match response != null

