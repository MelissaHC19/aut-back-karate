Feature: Comentarios de publicaciones

  Background:
    * url baseUrl
    * header Accept = 'application/json'
    * header Content-Type = 'application/json'

  Scenario: Obtener la lista completa de comentarios de una publicación en específico
    Given path '/posts/1/comments'
    When method GET
    Then status 200
    And match each response contains { postId: 1 }
    And match each response contains { body: '#notnull' }