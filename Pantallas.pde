// Representación de la pantalla de inicio
void dibujarInicio() {
  background(VERDE_OSCURO);

  imageMode(CORNER);

  // Fondo de la pantalla
  image(fondoVerde, 0, 0, width, height);

  // Marco ornamental
  image(marcoPantalla, 0, 0, width, height);
}