Feature: CreateToken
  Scenario: Login
    * url baseURL
    * path 'users/signin'
    
    # JSON dosyasından okuma yapılıyor
    * def myBody = read('classpath:body/login.json')
    
    * request myBody
    * method post
    * def Token = response.token