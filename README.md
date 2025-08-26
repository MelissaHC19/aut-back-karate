# Automatización de Pruebas: `aut-back-karate`

Descripción: solución básica para la automatización de pruebas de APIs utilizando **Karate DSL**.

---

## Tecnologías Seleccionadas

Este proyecto utiliza las siguientes herramientas y librerías clave:

| Concepto                                    | Descripción                                                                                                        |
|:--------------------------------------------| :----------------------------------------------------------------------------------------------------------------- |
| **Karate DSL (Version v1.4.1) Open source** | Framework principal para pruebas de APIs. Define las interacciones HTTP y las validaciones.                        |
| **Java (JDK 17)**                           | Lenguaje de programación en el que está construido el proyecto.                                                    |
| **Gradle (8.14.3)**                         | Sistema de construcción que gestiona las dependencias, la compilación y la ejecución de tareas.                  |
| **JUnit 5**                                 | Framework de pruebas que se integra con Karate para la orquestación y reporte de los tests.                       |
| **SLF4J**                                   | Interfaz de logging, utilizada para mostrar mensajes y resultados de los tests en la consola.                      |

---

## ¿Cómo se prepara el ambiente de desarrollo?

> Prerrequisitos básicos para la configuración del ambiente de desarrollo:
>
> * **Java Development Kit (JDK):** Versión 21 o superior.
> * **Gradle:** El proyecto incluye el `gradlew` wrapper, que descarga la versión necesaria (8.8+). No se requiere instalación global de Gradle.
> * **IntelliJ IDEA:** Community/Version/Plugins (O cualquier IDE compatible con Java y Gradle).
    (Ejemplo mi primer test)
---

## ¿Cómo se ejecutan las pruebas?

### **Desde IntelliJ IDEA**

1.  Abrir el archivo `src/test/java/com/ejemplo/tests/TestRunner.java`.
2.  Hacer clic en el icono de "Play" (verde) al lado del método `@Karate.Test` que se desea ejecutar (ej. `testResourceUserCreationFlow()`).

### **Desde la terminal**

Abrir la terminal en la raíz del proyecto (`aut-back-reqres/`).

* **Ejecutar todas las pruebas:**
    ```bash
    ./gradlew test
    ```
* **Ejecutar un método de prueba específico:**
    ```bash
    ./gradlew test --tests "com.ejemplo.tests.TestRunner.testResourceUserCreationFlow"
    ```

---

## Estructura del proyecto

Karate organiza las pruebas utilizando las siguientes componentes clave:

* **`Feature`:** Define el propósito general de un conjunto de escenarios de prueba.
* **`Background`:** Contiene pasos que se ejecutan antes de cada `Scenario` en un `Feature` (útil para configuración común como `url` y `headers`).
* **`Scenario` / `Scenario Outline`:** Describe un caso de prueba individual. `Scenario Outline` se usa para pruebas Data-Driven.
* **`Given` / `When` / `Then` / `And` / `*`:** Palabras clave Gherkin que definen los pasos de la prueba:
    * `Given`: Establece una precondición.
    * `When`: Define la acción o interacción.
    * `Then`: Especifica la validación del resultado.
    * `And`: Pasos adicionales.
    * `*`: Paso genérico de Karate para diversas operaciones (definir variables, llamar funciones, etc.).
* **`karate-config.js`:** Archivo JavaScript que se carga al inicio de cada `Feature`, permitiendo definir variables globales, URLs base (`baseUrl`), y claves de API (`reqresApiKey`).

---

## Manejo de reportes

Karate genera automáticamente reportes HTML detallados de las ejecuciones de las pruebas para una fácil visualización.

* **Generación:** los reportes se crean automáticamente después de cada ejecución de la tarea `test` de Gradle (`./gradlew test`).
* **Ubicación:** se pueden encontrar los reportes en la siguiente ruta dentro del proyecto:
  `aut-back-reqres/build/karate-reports/`
* **Acceso:** abrir el archivo `karate-summary.html` en el navegador web para ver un resumen de las ejecuciones de pruebas.

---
## Mi Primer Test: Ejemplo Sencillo

Aquí se describe cómo construir una prueba API básica en Karate para obtener un recurso simple.

### **1. El Archivo `.feature` (`simple-get-test.feature`)**

Crea un nuevo archivo en `src/test/resources/features/api/simple-get-test.feature` y pega el siguiente contenido:

```gherkin
# src/test/resources/features/api/simple-get-test.feature
Feature: Mi primera prueba GET - Obtener un TODO

  Scenario: Obtener un item de la lista de todos (TODO)
    # Define la URL base o completa del endpoint a probar.
    # Aquí usamos la URL completa directamente, sin 'baseUrl' para simplicidad inicial.
    Given url '[https://jsonplaceholder.typicode.com/todos/1](https://jsonplaceholder.typicode.com/todos/1)'
    # Define el método HTTP a utilizar (GET, POST, PUT, DELETE, etc.).
    When method GET
    # Aserta que el código de estado de la respuesta sea 200 (OK).
    Then status 200
    # Aserta que el campo 'id' en la respuesta JSON es igual a 1.
    And match response.id == 1
    # Aserta que el campo 'title' en la respuesta JSON es igual a 'delectus aut autem'.
    And match response.title == 'delectus aut autem'
    # Aserta que el campo 'completed' en la respuesta JSON es igual a false.
    And match response.completed == false
```
2. Ejecutando este Test
   Para ejecutar esta prueba, necesitarás añadir un nuevo método en tu TestRunner.java.

Actualiza TestRunner.java:
Abre src/test/java/com/ejemplo/tests/TestRunner.java y añade el siguiente método.

    // ... (otras importaciones y la clase TestRunner)

    class TestRunner {

        // ... (otros métodos @Karate.Test)

        // Nuevo método para ejecutar el test GET simple
        @Karate.Test
        Karate testSimpleGetExample() {
            return Karate.run("classpath:features/api/simple-get-test.feature");
        }
    }

Ejecución:
Puedes ejecutarlo desde IntelliJ (botón "Play" junto al método testSimpleGetExample()) o desde la terminal:
```bash
    ./gradlew test --tests "com.ejemplo.tests.TestRunner.testSimpleGetExample"
```
