<?php
include("conexion.php");

$resultado = $conexion->query("SELECT * FROM hotel");

while($fila = $resultado->fetch_assoc()){
    echo $fila['nombre'] . "<br>";
}
?>