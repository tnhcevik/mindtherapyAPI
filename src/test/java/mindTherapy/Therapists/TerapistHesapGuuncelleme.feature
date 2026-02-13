Feature: Therapist Account Update

  Background:
    * def myToken = call read('classpath:caller/tokenCall.feature') {email:'jotepa7669@wacold.com',password:'Asd1234.'};
    * def authToken = 'Bearer '+myToken.Token


  Scenario: Update Therapist Account Information
    * url baseURL
    * path 'therapists/stripe/update-account'
    * header Authorization = authToken
    * header Content-Type = 'application/json'

    * def requestBody =
    """
    {
      "email": "therapist@example.com",
      "individual": {
        "first_name": "John",
        "last_name": "Doe",
        "email": "john.doe@example.com",
        "phone": "+447700900123",
        "dob": {
          "day": 15,
          "month": 6,
          "year": 1990
        },
        "address": {
          "line1": "123 Main Street",
          "line2": "Apt 4B",
          "city": "London",
          "state": "England",
          "postal_code": "SW1A 1AA",
          "country": "GB"
        }
      },
      "business_profile": {
        "mcc": "string",
        "url": "https://example.com"
      },
      "settings": {
        "payouts": {
          "schedule": {
            "interval": "daily"
          }
        }
      },
      "metadata": {
        "additionalProp1": "string",
        "additionalProp2": "string",
        "additionalProp3": "string"
      }
    }
    """

    * request requestBody
    * method put
    * status 404
    * print response
    * match response.message == 'Stripe account not found'