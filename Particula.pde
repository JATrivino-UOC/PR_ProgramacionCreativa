// Una luz con emisión diferida y movimiento en píxeles y segundos.
class Particula {
  private final int PASOS_SEGUNDO = 120;
  private final float ATRACCION = 2200;
  private final float ROZAMIENTO = 2.2;
  private final float VELOCIDAD_MAXIMA = 690;
  private final float RADIO_LLEGADA = 14;

  private final PVector posicion, velocidad, objetivo;
  private final PVector aceleracion = new PVector();
  private final float tamano, opacidadMaxima;
  private final color tono;
  private final int nacimiento;
  private final int vidaMs = 1350;
  private int pasos;
  private float opacidad;
  private boolean activa = true;

  Particula(PVector origen, PVector destino, int instante) {
    posicion = origen.copy();
    objetivo = destino.copy();
    objetivo.add(random(-12, 12), random(-12, 12));
    nacimiento = instante;
    velocidad = new PVector(random(-95, 35), random(-115, 115));
    tamano = random(2, 6);
    tono = random(1) < 0.5 ? lerpColor(DORADO, #FFE08A, random(1))
                          : lerpColor(#FFE08A, CREMA, random(1));
    opacidadMaxima = random(165, 230);
  }

  // La dirección se recalcula en cada paso. Para masa unidad, la fuerza
  // neta de atracción y rozamiento equivale a la aceleración.
  private void integrar() {
    aceleracion.set(objetivo).sub(posicion).normalize().mult(ATRACCION);
    aceleracion.x -= ROZAMIENTO * velocidad.x;
    aceleracion.y -= ROZAMIENTO * velocidad.y;
    velocidad.x += aceleracion.x / PASOS_SEGUNDO;
    velocidad.y += aceleracion.y / PASOS_SEGUNDO;
    velocidad.limit(VELOCIDAD_MAXIMA);
    posicion.x += velocidad.x / PASOS_SEGUNDO;
    posicion.y += velocidad.y / PASOS_SEGUNDO;
  }

  // El desfase de nacimiento reparte la emisión aunque cambien los FPS.
  void actualizar(int ahora) {
    int edad = ahora - nacimiento;
    if (!activa || edad < 0) return;
    if (edad >= vidaMs) {
      activa = false;
      return;
    }
    int pendientes = edad * PASOS_SEGUNDO / 1000;
    while (pasos < pendientes) {
      integrar();
      pasos++;
      if (posicion.dist(objetivo) <= RADIO_LLEGADA) {
        activa = false;
        return;
      }
    }

    // Entrada gradual y desvanecimiento por proximidad o por fin de vida.
    float entrada = constrain(edad / 90.0, 0, 1);
    float llegada = constrain((posicion.dist(objetivo) - RADIO_LLEGADA) / 95, 0, 1);
    float salida = constrain((vidaMs - edad) / 180.0, 0, 1);
    opacidad = opacidadMaxima * entrada * min(llegada, salida);
  }

  boolean finalizada() {
    return !activa;
  }

  // Los halos comparten centro con el núcleo y no requieren texturas.
  void dibujar() {
    if (!activa || opacidad <= 0) return;
    pushStyle();
    ellipseMode(CENTER);
    noStroke();
    fill(tono, opacidad * 0.08);
    circle(posicion.x, posicion.y, tamano * 4);
    fill(tono, opacidad * 0.21);
    circle(posicion.x, posicion.y, tamano * 2.3);
    fill(tono, opacidad);
    circle(posicion.x, posicion.y, tamano);
    popStyle();
  }
}