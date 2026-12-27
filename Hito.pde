// Aspectos posibles de una fase en el camino de la memoria.
enum EstadoHito {
  BLOQUEADO, DISPONIBLE, ACTIVO, COMPLETADO
}

// El contorno de las fases completadas deja destacar el halo del hito activo.
final color CONTORNO_HITO_COMPLETADO = #647B48;

// Cada hito conserva su fase y su posición en el paisaje.
class Hito {
  private final int fase;
  private final float x, y, radio;
  private EstadoHito estado;
  private boolean pulsado = false;

  Hito(int fase, float x, float y, float radio, EstadoHito estado) {
    this.fase = fase;
    this.x = x;
    this.y = y;
    this.radio = radio;
    this.estado = estado;
  }

  // Permite cambiar el aspecto sin reconstruir el recorrido.
  void establecerEstado(EstadoHito nuevoEstado) {
    estado = nuevoEstado;
    pulsado = false;
  }

  // Solo el disco activo responde al ratón. El halo queda fuera del área de clic.
  boolean activoBajoCursor() {
    return estado == EstadoHito.ACTIVO && dist(mouseX, mouseY, x, y) <= radio;
  }

  // Recuerda si el clic empezó dentro del hito.
  void pulsar() {
    pulsado = activoBajoCursor();
  }

  // Al soltar fuera se cancela el clic. La pulsación se consume una sola vez.
  boolean soltar() {
    boolean activar = pulsado && activoBajoCursor();
    pulsado = false;
    return activar;
  }

  // Etiqueta informativa bajo el aro, fuera del área de clic del medallón.
  void dibujarIndicador(int recuperados, int total) {
    float centroY = y + radio + 27;
    pushStyle();
    rectMode(CENTER);
    noStroke();
    fill(VERDE_OSCURO);
    rect(x, centroY, 48, 26, 5);
    fill(CREMA);
    textFont(fuenteNegrita, 22);
    textAlign(CENTER, CENTER);
    text(recuperados + "/" + total, x, centroY - 2);
    popStyle();
  }

  // Dibuja el medallón y distingue las fases por su contorno y luminosidad.
  void dibujar() {
    pushStyle();
    ellipseMode(CENTER);
    float diametro = radio * 2;
    color interior = MARRON;
    color borde = DORADO;
    color numero = CREMA;

    noStroke();
    fill(0, 100);
    ellipse(x, y + 3, diametro + 4, diametro + 4);

    switch (estado) {
    case BLOQUEADO:
      interior = lerpColor(MARRON, VERDE_OSCURO, 0.45);
      borde = lerpColor(DORADO, MARRON, 0.45);
      numero = lerpColor(CREMA, MARRON, 0.25);
      break;
    case DISPONIBLE:
      // El dorado sin atenuar identifica la próxima fase habilitada.
      break;
    case ACTIVO:
      // Un ciclo de tres segundos mantiene el ritmo aunque varíen los FPS.
      float intensidad = 85 + 35 * sin(TWO_PI * (millis() % 3000) / 3000.0);
      if (activoBajoCursor()) {
        intensidad += 40;
        borde = PERGAMINO;
        // El contraste simula presión sin desplazar ni redimensionar el disco.
        if (pulsado) {
          interior = lerpColor(MARRON, VERDE_OSCURO, 0.6);
          borde = CREMA;
        }
      }
      fill(DORADO, intensidad);
      ellipse(x, y, diametro + 26, diametro + 26);
      noFill();
      stroke(CREMA);
      strokeWeight(2);
      ellipse(x, y, diametro + 12, diametro + 12);
      break;
    case COMPLETADO:
      noFill();
      stroke(CONTORNO_HITO_COMPLETADO);
      strokeWeight(2.5);
      ellipse(x, y, diametro + 10, diametro + 10);
      break;
    }

    // El disco y el número comparten el mismo centro en los cuatro estados.
    fill(interior);
    stroke(borde);
    strokeWeight(3);
    ellipse(x, y, diametro, diametro);
    textFont(fuenteTitulo, radio);
    textAlign(CENTER, CENTER);
    fill(numero);
    text(fase, x, y);
    popStyle();
  }
}
