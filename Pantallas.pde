// Representación de la pantalla de inicio
void dibujarInicio() {
  background(VERDE_OSCURO);

  imageMode(CORNER);

  // Fondo de la pantalla
  image(fondoVerde, 0, 0, width, height);

  // Marco ornamental
  image(marcoPantalla, 0, 0, width, height);

  // Título y texto introductorio
  dibujarTituloInicio();

  // Fotografía inclinada en la mitad derecha del collage.
  personaje.dibujarRetrato(925, 350, 360, 4);
}


// Representación del título y texto introductorio
void dibujarTituloInicio() {
  pushStyle();

  textAlign(CENTER, CENTER);

  // Título del videojuego
  textFont(fuenteTitulo);
  textSize(60);
  fill(DORADO);

  text("Fragmentos", 390, 185);
  text("de Memoria", 390, 260);

  // Separador ornamental
  stroke(DORADO);
  strokeWeight(1.5);

  line(150, 320, 375, 320);
  line(405, 320, 630, 320);

  // Rombo central del separador
  noStroke();
  quad(390, 313, 397, 320, 390, 327, 383, 320);

  // Frase introductoria
  textFont(fuenteCursiva);
  textSize(30);
  fill(CREMA);

  text("Nuestros recuerdos nos hacen", 390, 365);
  text("quienes somos.", 390, 400);

  popStyle();
}