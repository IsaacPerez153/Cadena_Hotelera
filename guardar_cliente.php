<?php
    include("php/navbar.php");
    include("conexion.php");

    $nombre = $_POST['nombre'];
    $direccion = $_POST['direccion'];
    $telefono = $_POST['telefono'];

    $sql = "INSERT INTO cliente (nombre, direccion, telefono)
            VALUES ('$nombre', '$direccion', '$telefono')";

    if ($conexion->query($sql) === TRUE) {
        echo "Cliente guardado correctamente";
    } else {
        echo "Error: " . $conexion->error;
    }
?>