// Gestiona el retrato y conserva la última versión preparada para dibujar.
class Personaje {
  private final PImage original;
  private PImage retratoVisible;
  private PImage siguienteRetrato;
  private float mezcla;
  private final int DIFUMINADO_MAXIMO = 38;
  private boolean difuminadoInicial;

  // Al inicio todavía no se ha recuperado ningún recuerdo.
  Personaje(PImage retrato) {
    original = retrato;
    reiniciarRetrato();
  }

  // Genera cada nivel a partir de la imagen intacta, nunca de otra copia filtrada.
  private PImage retratoConFiltro(int nivel) {
    if (nivel == 0) return original;
    PImage copia = original.get();
    copia.filter(BLUR, nivel);
    return copia;
  }

  // Descarta también una posible transición interrumpida por el reinicio.
  void reiniciarRetrato() {
    siguienteRetrato = null;
    mezcla = 0;
    if (!difuminadoInicial) {
      retratoVisible = retratoConFiltro(DIFUMINADO_MAXIMO);
    }
    difuminadoInicial = true;
  }

  // Solo al confirmar el acierto se prepara el destino, sin cambiar la vista.
  void prepararTransicion(int porcentaje) {
    int nivel = round(map(porcentaje, 0, 100, DIFUMINADO_MAXIMO, 0));
    siguienteRetrato = retratoConFiltro(nivel);
    mezcla = 0;
  }

  // Tras el fundido se conserva solo la nueva vista y la foto original.
  void actualizarTransicion(float avance) {
    if (siguienteRetrato == null) return;
    mezcla = avance;
    if (avance >= 1) {
      retratoVisible = siguienteRetrato;
      siguienteRetrato = null;
      difuminadoInicial = false;
      mezcla = 0;
    }
  }

  // La luz se desvanece en ambos extremos y queda detrás del marco.
  private void dibujarHalo(float ancho, float alto) {
    float intensidad = 4 * mezcla * (1 - mezcla);
    if (intensidad <= 0) return;
    noFill();
    strokeWeight(2);
    for (int i = 1; i <= 10; i++) {
      float interior = 1 - i / 11.0;
      stroke(lerpColor(DORADO, CREMA, interior), 125 * intensidad * interior * interior);
      rect(0, 0, ancho + 42 + 4*i, alto + 42 + 4*i, 3 + 2*i);
    }
  }

  // Ajusta la altura al ancho indicado sin deformar la fotografía.
  void dibujarRetrato(float x, float y, float ancho, float grados) {
    float alto = ancho * original.height / original.width;
    pushMatrix();
    pushStyle();

    // La foto y el marco giran juntos alrededor de su centro.
    translate(x, y);
    rotate(radians(grados));
    rectMode(CENTER);
    imageMode(CENTER);
    noTint();
    dibujarHalo(ancho, alto);
    dibujarMarco(ancho, alto);
    image(retratoVisible, 0, 0, ancho, alto);
    if (siguienteRetrato != null && mezcla > 0) {
      tint(255, 255 * mezcla);
      image(siguienteRetrato, 0, 0, ancho, alto);
      noTint();
    }

    popStyle();
    popMatrix();
  }

  // Simula una fotografía antigua con sombra, cartón y un filete dorado.
  private void dibujarMarco(float ancho, float alto) {
    noStroke();
    fill(0, 80);
    rect(6, 9, ancho + 42, alto + 42, 3);
    fill(MARRON);
    rect(0, 0, ancho + 42, alto + 42, 3);
    fill(PERGAMINO);
    stroke(DORADO);
    strokeWeight(2);
    rect(0, 0, ancho + 34, alto + 34);

    // Dos líneas de distinta intensidad dan relieve al borde interior.
    noFill();
    stroke(MARRON, 110);
    strokeWeight(1);
    rect(0, 0, ancho + 24, alto + 24);
    stroke(MARRON);
    strokeWeight(3);
    rect(0, 0, ancho + 3, alto + 3);
  }
}