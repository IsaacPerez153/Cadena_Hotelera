<?php
    include('conexion.php');
    $res=$conexion->query("SELECT * FROM hotel");
    $datos=[];
    while($f=$res->fetch_assoc()) $datos[]=$f;
    echo json_encode($datos);
?>