@jsonplaceholder @feature_chaining @title_extraction
Feature: Creación de publicación con datos encadenados

  Background:
    * url baseUrl
    * header Accept = 'application/json'
    * header Content-Type = 'application/json'

  Scenario: publicación creada exitosamente con título derivado de una publicación existente
    Given path '/posts/1'
    When method GET
    Then status 200
    And match response.id == 1
    * print '>>> Título original de la publicación 1:', response.title
    * def originalTitle = response.title

    * def palabras = originalTitle.split(' ')
    * def nuevoTituloParaPublicacion = palabras[0] + ' ' + palabras[1]
    * print '>>> Nuevas dos palabras para el título de la publicación:', nuevoTituloParaPublicacion

    Given path '/posts'
    And request { "title": #(nuevoTituloParaPublicacion), "body": "Este es una nueva publicación creada con un título extraído.", "userId": 10 }
    When method POST
    Then status 201
    And match response.id == '#notnull'
    And match response.title == nuevoTituloParaPublicacion
    And match response.body == 'Este es una nueva publicación creada con un título extraído.'
    And match response.userId == 10
    * print '>>> Nueva publicación creada con ID:', response.id