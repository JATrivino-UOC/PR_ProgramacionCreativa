// Aspectos posibles de una fase en el camino de la memoria.
enum EstadoHito {
  BLOQUEADO, DISPONIBLE, ACTIVO, COMPLETADO
}

// Cada hito conserva su fase y su posición en el paisaje.
class Hito {
  private final int fase;
  private final float x, y, radio;
  private EstadoHito estado;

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
      // Halo y anillo exterior para destacar la fase actual.
      fill(DORADO, 85);
      ellipse(x, y, diametro + 26, diametro + 26);
      noFill();
      stroke(CREMA);
      strokeWeight(2);
      ellipse(x, y, diametro + 12, diametro + 12);
      break;
    case COMPLETADO:
      noFill();
      stroke(ACIERTO);
      strokeWeight(5);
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