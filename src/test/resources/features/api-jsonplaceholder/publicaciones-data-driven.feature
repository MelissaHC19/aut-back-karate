@data_driven @crear_publicacion_json
Feature: Crear múltiples publicaciones con datos Data-Driven (JSON)

  Background:
    * url baseUrl
    * header Accept = 'application/json'
    * header Content-Type = 'application/json'

  Scenario Outline: Crear una publicación exitosamente usando datos externos
    Given path '/posts'
    And request { "title": "<titulo>", "body": "<contenido>", "userId": <idUsuario> }
    When method POST
    Then status 201
    And match response.title == '<titulo>'
    And match response.body == '<contenido>'
    And match response.userId == <idUsuario>
    And match response.id == '#notnull'
    * print '>>> Publicación creada: ' + response.title + ' (ID: ' + response.id + ')'

    Examples:
      | read('classpath:data/publicaciones.json') |