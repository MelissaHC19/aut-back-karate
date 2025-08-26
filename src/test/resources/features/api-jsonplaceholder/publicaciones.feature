Feature: publicaciones

  Background:
    * url baseUrl
    * header Accept = 'application/json'
    * header Content-Type = 'application/json'

    Scenario: obtener la lista completa de publicaciones
      Given path '/posts'
      When method GET
      Then status 200
      And match response == '#notnull'