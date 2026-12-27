/*
 * La clase Personaje dibuja al protagonista y su marco.
 * Mezcla dos niveles de difuminado para recuperar la nitidez poco a poco.
 */

class Personaje {
  private final PImage original;
  // Durante el fundido, mezcla pasa de 0 a 1.
  private PImage retratoVisible;
  private PImage siguienteRetrato;
  private float mezcla;
  private final int DIFUMINADO_MAXIMO = 38;
  private boolean difuminadoInicial;

  Personaje(PImage retrato) {
    original = retrato;
    reiniciarRetrato();
  }

  // Aplica BLUR a una copia del original para que los filtros no se acumulen.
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

  // Prepara el nuevo retrato al acertar. Se mostrará cuando lleguen las luces.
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

  // La intensidad del halo es máxima a mitad del fundido y nula en los extremos.
  private void dibujarHalo(float ancho, float alto) {
    float intensidad = 4 * mezcla * (1 - mezcla);
    if (intensidad <= 0) return;
    noFill();
    strokeWeight(2);
    for (int i = 1; i <= 10; i++) {
      float interior = 1 - i / 11.0;
      stroke(lerpColor(DORADO, CREMA, interior), 125 * intensidad * interior * interior);
      rect(0, 0, ancho + 42 + 4 * i, alto + 42 + 4 * i, 3 + 2 * i);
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
    }

    popStyle();
    popMatrix();
  }

  // La sombra, el cartón y el borde dorado dan aspecto de foto antigua.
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
