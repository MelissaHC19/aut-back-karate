Feature: Actualización de publicación

  Background:
    * url baseUrl
    * header Accept = 'application/json'
    * header Content-Type = 'application/json'

  Scenario: Actualizar una publicación en específico exitosamente
    Given path '/posts/1'
    And request { title: 'Mi Primera Actualización', body: 'Actualizando por primera vez una publicación.' }
    When method PATCH
    Then status 200
    And match response.id == 1
    And match response.title == 'Mi Primera Actualización'
    And match response.body == 'Actualizando por primera vez una publicación.'
    * print '>>> Publicación actualizada: ' + response.title + ' (ID: ' + response.id + ')'