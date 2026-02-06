Feature: CreateToken
  Scenario: Login
    * url baseURL
    * path '/users/signin'
    * def myBody =
    """
    {
    "email": '#(email)',
    "password": '#(password)'

    }
    """
    * request myBody
    * method post
    * def Token = response.token


