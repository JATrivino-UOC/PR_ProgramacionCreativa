// El número pertenece a la posición del tablero, no al identificador del CSV.
class Tarjeta {
  private boolean visible = true;
  // Geometría compartida por el dibujo y la detección en recuperación.
  private final float rx, ry;
  private final float anchoRec = 140, altoRec = 103;
  final int numero;
  final Recuerdo recuerdo;
  final float x, y, ancho, alto;

  // La posición corresponde a la esquina superior izquierda.
  Tarjeta(int numero, Recuerdo recuerdo, float x, float y, float ancho, float alto) {
    this.numero = numero;
    rx = 450 + ((numero - 1) % 5) * 152;
    ry = 360 + ((numero - 1) / 5) * 115;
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
    dibujarCaraVisible(x, y, ancho, alto);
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

  // Se excluyen los huecos y las esquinas exteriores al borde redondeado.
  boolean bajoCursorRecuperacion() {
    float dx = mouseX - constrain(mouseX, rx + 7, rx + anchoRec - 7);
    float dy = mouseY - constrain(mouseY, ry + 7, ry + altoRec - 7);
    return dx * dx + dy * dy <= 49;
  }

  // Solo un acierto reciente descubre la imagen. El verde permanece después.
  void dibujarRecuperacion(boolean recuperada, boolean elegida, boolean encima, boolean pulsada) {
    pushStyle();
    if (recuperada && elegida) {
      dibujarMarco(rx, ry, anchoRec, altoRec);
      dibujarCaraVisible(rx, ry, anchoRec, altoRec);
    } else {
      dibujarReverso(rx, ry, anchoRec, altoRec);
    }

    rectMode(CORNER);
    if (recuperada || elegida) {
      noFill();
      stroke(recuperada ? ACIERTO : ERROR);
      strokeWeight(4);
      rect(rx, ry, anchoRec, altoRec, 7);
    } else if (encima) {
      // La pulsación oscurece la tarjeta sin cambiar el área de clic.
      if (pulsada) fill(VERDE_OSCURO, 85);
      else fill(DORADO, 45);
      stroke(pulsada ? CREMA : PERGAMINO);
      strokeWeight(2);
      rect(rx, ry, anchoRec, altoRec, 7);
    }
    popStyle();
  }

  // El pie compacto deja más espacio a la fotografía durante el acierto.
  private void dibujarCaraVisible(float x, float y, float ancho, float alto) {
    boolean compacta = alto == altoRec;
    // La menor escala permite ver la foto completa, incluso si es vertical.
    float anchoFoto = ancho - 14;
    float altoFoto = alto - (compacta ? 34 : 48);
    noStroke();
    fill(VERDE_OSCURO);
    rect(x + 7, y + 7, anchoFoto, altoFoto);
    PImage foto = recuerdo.fotografia;
    float escala = min(anchoFoto / foto.width, altoFoto / foto.height);
    imageMode(CENTER);
    image(foto, x + ancho / 2, y + 7 + altoFoto / 2, foto.width * escala, foto.height * escala);

    // El disco dorado distingue el número que hay que memorizar del año.
    float pie = y + alto - (compacta ? 14 : 21);
    ellipseMode(CENTER);
    fill(DORADO);
    float diametro = compacta ? 21 : 33;
    ellipse(x + 26, pie, diametro, diametro);
    textAlign(CENTER, CENTER);
    textFont(fuenteTitulo, compacta ? 15 : 22);
    fill(VERDE_OSCURO);
    text(str(numero), x + 26, pie);
    stroke(DORADO, 160);
    strokeWeight(1);
    if (!compacta) line(x + 53, pie, x + ancho - 90, pie);
    textFont(fuenteTitulo, compacta ? 16 : 21);
    fill(CREMA);
    text(str(recuerdo.anio), x + ancho - (compacta ? 37 : 48), pie);

  }
}