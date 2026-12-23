Juego juego;


void setup() {
  size(1280, 720);
  surface.setTitle("Fragmentos de Memoria");
  frameRate(60);

  cargarRecursos();
  juego = new Juego();
}

void draw() {
  juego.dibujar();
}
// El juego solo recibe eventos del botón izquierdo del ratón.
void mousePressed() {
  if (mouseButton == LEFT) juego.pulsarRaton();
}

// Completa el clic incluso si el puntero ha salido del botón.
void mouseReleased() {
  if (mouseButton == LEFT) juego.soltarRaton();
}