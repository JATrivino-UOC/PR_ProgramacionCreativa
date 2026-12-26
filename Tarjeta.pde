// El número pertenece a la posición del tablero, no al identificador del CSV.
class Tarjeta {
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

  // El pie de la tarjeta deja libre toda la fotografía.
  void dibujarCaraVisible() {
    pushStyle();
    rectMode(CORNER);
    noStroke();
    fill(0, 100);
    rect(x, y + 4, ancho, alto, 7);
    stroke(DORADO);
    strokeWeight(2);
    fill(MARRON);
    rect(x, y, ancho, alto, 7);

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
    popStyle();
  }
}