// Botón reutilizable. Las coordenadas indican el centro del control.
class Boton {
  private final float x, y, ancho, alto, radio;
  private String texto;
  private boolean habilitado;
  private boolean pulsado = false;

  Boton(float x, float y, float ancho, float alto, String texto, boolean habilitado) {
    this.x = x;
    this.y = y;
    this.ancho = ancho;
    this.alto = alto;
    this.texto = texto;
    this.habilitado = habilitado;
    radio = min(ancho, alto) / 2;
  }

  // Cambia el rótulo sin alterar la posición ni la zona de clic.
  void establecerTexto(String nuevoTexto) {
    texto = nuevoTexto;
  }

  // Deshabilitar el botón también cancela cualquier pulsación en curso.
  void establecerHabilitado(boolean activo) {
    habilitado = activo;
    if (!activo) pulsado = false;
  }

  // La zona activa respeta las esquinas redondeadas del botón.
  boolean bajoCursor() {
    float dx = max(0, abs(mouseX - x) - ancho / 2 + radio);
    float dy = max(0, abs(mouseY - y) - alto / 2 + radio);
    return habilitado && dx * dx + dy * dy <= radio * radio;
  }

  // Solo se inicia el clic dentro del control habilitado.
  void pulsar() {
    pulsado = bajoCursor();
  }

  // Consumir la pulsación impide que una segunda liberación repita la acción.
  boolean soltar() {
    boolean activar = pulsado && bajoCursor();
    pulsado = false;
    return activar;
  }

  // Adapta el relieve y los colores al estado del botón.
  void dibujar() {
    boolean encima = bajoCursor();
    boolean presionado = pulsado && encima;
    float centroY = presionado ? y + 2 : y;
    color fondo = VERDE_OLIVA;
    color borde = DORADO;
    color letras = CREMA;

    if (!habilitado) {
      fondo = VERDE_OSCURO;
      borde = MARRON;
      letras = lerpColor(CREMA, VERDE_OSCURO, 0.45);
    } else if (presionado) {
      fondo = lerpColor(VERDE_OLIVA, VERDE_OSCURO, 0.55);
    } else if (encima) {
      fondo = lerpColor(VERDE_OLIVA, ACIERTO, 0.28);
      borde = PERGAMINO;
    }

    pushStyle();
    rectMode(CENTER);
    if (habilitado && !presionado) {
      noStroke();
      fill(0, 95);
      rect(x, y + 4, ancho, alto, radio);
    }
    stroke(borde);
    strokeWeight(2);
    fill(fondo);
    rect(x, centroY, ancho, alto, radio);

    textFont(fuenteNegrita, 32);
    textAlign(CENTER, CENTER);
    fill(letras);
    text(texto, x, centroY);
    popStyle();
  }

  // Variante circular de 42 píxeles con confirmación exclusivamente visual.
  void dibujarSonido(boolean esMusica, boolean activo) {
    boolean encima = bajoCursor();
    boolean presionado = pulsado && encima;
    color fondo = encima ? lerpColor(MARRON, DORADO, 0.25) : MARRON;
    if (presionado) fondo = lerpColor(MARRON, VERDE_OSCURO, 0.5);
    pushStyle();
    pushMatrix();
    translate(x, y + (presionado ? 2 : 0));
    ellipseMode(CENTER);
    fill(fondo);
    stroke(encima ? PERGAMINO : DORADO);
    strokeWeight(2);
    circle(0, 0, ancho);

    // Nota musical doble o altavoz con dos ondas.
    noStroke();
    fill(CREMA);
    if (esMusica) {
      ellipse(-8, 8, 8, 6);
      ellipse(5, 5, 8, 6);
      quad(-6, -8, 9, -11, 9, -6, -6, -3);
      stroke(CREMA);
      line(-5, -6, -5, 8);
      line(8, -8, 8, 5);
    } else {
      rectMode(CENTER);
      rect(-8, 0, 7, 9);
      quad(-6, -4, 1, -10, 1, 10, -6, 4);
      noFill();
      stroke(CREMA);
      arc(0, 0, 13, 13, -PI/4, PI/4);
      arc(0, 0, 22, 22, -PI/4, PI/4);
    }
    // El margen oscuro separa la diagonal de los trazos del icono.
    if (!activo) {
      stroke(fondo);
      strokeWeight(6);
      line(-11, 11, 11, -11);
      stroke(CREMA);
      strokeWeight(2.5);
      line(-11, 11, 11, -11);
    }
    popMatrix();
    popStyle();
  }
}
