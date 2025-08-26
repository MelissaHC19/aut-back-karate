Feature: Eliminación de publicación

  Background:
    * url baseUrl
    * header Accept = 'application/json'
    * header Content-Type = 'application/json'

  Scenario: Eliminar una publicación en específico exitosamente
    Given path '/posts/2'
    When method DELETE
    Then status 200
    And match response == {}