<!DOCTYPE html>
  <html>
    <head>
      <link rel="stylesheet" href="css/estilos.css">
      <link rel="stylesheet" href="https://unpkg.com/leaflet/dist/leaflet.css" />
      <script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>
    </head>
    <body>

    <header class="header">
    <div class="frame">
      <img src="img/logo.png" alt="Logo Cadena">
    </div>
    <div class="frame">
      <img src="img/eslogan.png" alt="eslogan">
    </div>
    <div class="frame">
      <img src="img/unam.png" alt="Logo UNAM">
    </div>
    </header>

      <?php include("php/navbar.php"); ?>

      <div class="container">
        <div class="carousel" id="hoteles"></div>
        <div id="map"></div>
      </div>

      <footer class="footer">
    <h1>Facultad de Estudios Superiores Cuautitlán Campo 4 </h1>
    <h1>
      <br> Misión : 
      <br> Vision :
      <br> Objetivos: 
    </h1>
  </footer>

  <script src="js/mapa.js"></script>
  </body>
  </html>
