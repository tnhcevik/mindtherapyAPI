Feature: Set New Password

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') {email:'jotepa7669@wacold.com',password:'Asd1234.'};
    * def authToken = 'Bearer '+myToken.Token

  Scenario: Set New Password with ID and Token

    * url baseURL
    * def id = '69125cca178a4ccc25603624'
    * def token = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY5MTI1Y2NhMTc4YTRjY2MyNTYwMzYyNCIsImVtYWlsIjoiam90ZXBhNzY2OUB3YWNvbGQuY29tIiwicm9sZSI6IlRIRVJBUElTVCIsImlhdCI6MTc3MDk2MzgxMSwiZXhwIjoxNzcwOTcxMDExfQ.BuZaDDfj6FaEhM5tdEG2l_stl7m4-GJnTID2NAtOHeE'
    * path 'therapists/set-new-password', id, token
    * request
      """
      {
        "password": "Asd1234."
      }
      """
    * method post
    * print response
