<?php
    $conexion = new mysqli("localhost", "root","","cadena_hotelera");

    if ($conexion->connect_error) {
        die("Error: " . $conexion->connect_error);
    }
?>