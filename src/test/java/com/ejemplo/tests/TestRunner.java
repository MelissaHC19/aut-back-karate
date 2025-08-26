package com.ejemplo.tests;

import com.intuit.karate.junit5.Karate;

class TestRunner {

    @Karate.Test
    Karate testPublicacionesChaining() {
        return Karate.run("classpath:features/api-jsonplaceholder/publicaciones-chaining.feature");
    }

    @Karate.Test
    Karate testPublicacionesDataDriven() {
        return Karate.run("classpath:features/api-jsonplaceholder/publicaciones-data-driven.feature");
    }

    @Karate.Test
    Karate testPublicaciones() {
        return Karate.run("classpath:features/api-jsonplaceholder/publicaciones.feature");
    }

    @Karate.Test
    Karate testPublicacionesComentarios() {
        return Karate.run("classpath:features/api-jsonplaceholder/publicaciones-comentarios.feature");
    }

    @Karate.Test
    Karate testPublicacionesEliminar() {
        return Karate.run("classpath:features/api-jsonplaceholder/publicaciones-eliminar.feature");
    }

    @Karate.Test
    Karate testPublicacionesActualizar() {
        return Karate.run("classpath:features/api-jsonplaceholder/publicaciones-actualizar.feature");
    }

    @Karate.Test
    Karate testUsuariosDataDriven() {
        return Karate.run("classpath:features/api-jsonplaceholder/usuarios-data-driven.feature");
    }

}