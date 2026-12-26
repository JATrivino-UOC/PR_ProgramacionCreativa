// El número pertenece a la posición del tablero, no al identificador del CSV.
class Tarjeta {
  private boolean visible = true;
  final int numero;
  final Recuerdo recuerdo;
  final float x, y, ancho, alto;

  // La posición corresponde a la esquina superior izquierda.
  Tarjeta(int numero, Recuerdo recuerdo, float x, float y, float ancho, float alto) {
    this.numero = numero;
    this.recuerdo = recuerdo;
    this.x = x;
    this.y = y;
    this.ancho = ancho;
    this.alto = alto;
  }

  // Cambiar de cara conserva la posición y el recuerdo asignado.
  void mostrar() {
    visible = true;
  }

  void ocultar() {
    visible = false;
  }

  // Ambas caras comparten la sombra, el marco y el fondo marrón.
  void dibujar() {
    if (!visible) {
      dibujarReverso(x, y, ancho, alto);
      return;
    }
    pushStyle();
    dibujarMarco(x, y, ancho, alto);
    dibujarCaraVisible();
    popStyle();
  }

  // El marco se adapta al espacio de cada pantalla.
  private void dibujarMarco(float x, float y, float ancho, float alto) {
    rectMode(CORNER);
    noStroke();
    fill(0, 100);
    rect(x, y + 4, ancho, alto, 7);
    stroke(DORADO);
    strokeWeight(2);
    fill(MARRON);
    rect(x, y, ancho, alto, 7);

  }

  // El tamaño de presentación no modifica la geometría de memorización.
  void dibujarReverso(float x, float y, float ancho, float alto) {
    pushStyle();
    dibujarMarco(x, y, ancho, alto);
    textFont(fuenteTitulo, min(72, alto * 0.46));
    textAlign(CENTER, CENTER);
    fill(CREMA);
    text(str(numero), x + ancho / 2, y + alto / 2);
    popStyle();
  }

  private void dibujarCaraVisible() {
    // La menor escala permite ver la foto completa, incluso si es vertical.
    float anchoFoto = ancho - 14;
    float altoFoto = alto - 48;
    noStroke();
    fill(VERDE_OSCURO);
    rect(x + 7, y + 7, anchoFoto, altoFoto);
    PImage foto = recuerdo.fotografia;
    float escala = min(anchoFoto / foto.width, altoFoto / foto.height);
    imageMode(CENTER);
    image(foto, x + ancho / 2, y + 7 + altoFoto / 2, foto.width * escala, foto.height * escala);

    // El disco dorado distingue el número que hay que memorizar del año.
    float pie = y + alto - 21;
    ellipseMode(CENTER);
    fill(DORADO);
    ellipse(x + 26, pie, 33, 33);
    textAlign(CENTER, CENTER);
    textFont(fuenteTitulo, 22);
    fill(VERDE_OSCURO);
    text(str(numero), x + 26, pie);
    stroke(DORADO, 160);
    strokeWeight(1);
    line(x + 53, pie, x + ancho - 90, pie);
    textFont(fuenteTitulo, 21);
    fill(CREMA);
    text(str(recuerdo.anio), x + ancho - 48, pie);

  }
}