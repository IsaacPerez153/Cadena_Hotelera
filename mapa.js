var map = L.map('map').setView([23.6,-102.5],5);

L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png').addTo(map);

fetch('php/obtener_hoteles.php')
.then(res=>res.json())
.then(data=>{
 data.forEach(h=>{
   let marker = L.marker([h.lat,h.lng]).addTo(map);
   marker.bindPopup(`<b>${h.nombre}</b><br>⭐ ${h.estrellas}<br>${h.disponible?'Disponible':'Lleno'}`);
   marker.on('dblclick',()=>{
     window.location='php/reservar.php?id='+h.id;
   });
 });
});