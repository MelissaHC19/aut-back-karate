Feature: Crear múltiples usuarios con datos Data-Driven (JSON)

  Background:
    * url baseUrl
    * header Accept = 'application/json'
    * header Content-Type = 'application/json'

  Scenario Outline: Crear un usuario exitosamente usando datos externos
    Given path '/users'
    And request <usuario>
    When method POST
    Then status 201
    And match response['0'].name == <usuario>['0'].name
    And match response['0'].username == <usuario>['0'].username
    And match response['0'].email == <usuario>['0'].email
    And match response['1'].name == <usuario>['1'].name
    And match response['1'].username == <usuario>['1'].username
    And match response['1'].email == <usuario>['1'].email
    And match response['2'].name == <usuario>['2'].name
    And match response['2'].username == <usuario>['2'].username
    And match response['2'].email == <usuario>['2'].email
    * print response

    Examples:
      | usuario |
      | read('classpath:data/usuarios.json') |


