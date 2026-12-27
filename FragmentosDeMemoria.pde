import processing.sound.*;

Juego juego;
Sonido sonido;


void setup() {
  size(1280, 720);
  surface.setTitle("Fragmentos de Memoria");
  frameRate(60);

  cargarRecursos();
  juego = new Juego();

  // La música pertenece a la aplicación y continúa al reiniciar la partida.
  sonido = new Sonido();
  sonido.cargarMusica(this);
  sonido.cargarEfectos(this);
  sonido.iniciarMusica();
}

// Processing pasa por aquí tanto al ejecutar exit() como al cerrar la ventana.
@Override
public void dispose() {
  if (sonido != null) sonido.liberar();
  super.dispose();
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
