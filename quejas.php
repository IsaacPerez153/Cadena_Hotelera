<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Quejas</title>
  <link rel="stylesheet" href="css/estilos.css">
</head>
<body>

<div class="contenedor-quejas">

  <h2>Formulario de Quejas</h2>

  <form action="php/guardar_queja.php" method="POST">

    <label>Nombre:</label>
    <input type="text" name="nombre" required>

    <label>Correo:</label>
    <input type="email" name="correo" required>

    <label>Tipo de problema:</label>
    <select name="tipo">
      <option value="servicio">Servicio</option>
      <option value="instalaciones">Instalaciones</option>
      <option value="reservacion">Reservación</option>
    </select>

    <label>Mensaje:</label>
    <textarea name="mensaje" rows="5" required></textarea>

    <button type="submit">Enviar Queja</button>

  </form>

</div>

</body>
</html>