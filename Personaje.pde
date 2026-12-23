// Gestiona el retrato y conserva la última versión preparada para dibujar.
class Personaje {
  private final PImage original;
  private PImage retratoVisible;
  private final int DIFUMINADO_MAXIMO = 38;
  private int difuminadoActual = -1;

  // Al inicio todavía no se ha recuperado ningún recuerdo.
  Personaje(PImage retrato) {
    original = retrato;
    actualizarRecuperacion(0);
  }

  // Admite porcentajes intermedios para la futura transición tras cada acierto.
  void actualizarRecuperacion(float porcentaje) {
    float memoria = constrain(porcentaje, 0, 100);
    int nivel = round(map(memoria, 0, 100, DIFUMINADO_MAXIMO, 0));
    if (nivel == difuminadoActual) {
      return;
    }

    // Cada filtro parte de una copia limpia para evitar acumular desenfoque.
    if (nivel > 0) {
      retratoVisible = original.get();
      retratoVisible.filter(BLUR, nivel);
    } else {
      retratoVisible = original;
    }
    difuminadoActual = nivel;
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
    dibujarMarco(ancho, alto);
    image(retratoVisible, 0, 0, ancho, alto);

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