Feature:

  Scenario:Sign Up User
    * url baseURL
    * path '/users/signup'
    * def myBody = read('classpath:body/signUp-User.json')
    * request myBody
    * method post
    * print response
    * status 201
    * match response.message == 'We sent to you an email,please verify your email adresss'
