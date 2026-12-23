// Pantallas previstas para el recorrido completo de la partida.
enum EstadoJuego {
  INICIO, CAMINO, INSTRUCCIONES, MEMORIZACION, RECUPERACION, RESULTADO
}

// Coordina la pantalla activa y dirige las entradas del ratón.
class Juego {
  private EstadoJuego estado = EstadoJuego.INICIO;
  private Boton comenzar = new Boton(390, 495, 270, 64, "Comenzar", true);

  // Posiciones iniciales sobre el sendero para el lienzo de 1280 × 720.
  private final Hito[] hitos = {
    new Hito(1, 120, 318, 30, EstadoHito.ACTIVO),
    new Hito(2, 350, 420, 30, EstadoHito.BLOQUEADO),
    new Hito(3, 625, 485, 30, EstadoHito.BLOQUEADO),
    new Hito(4, 890, 300, 30, EstadoHito.BLOQUEADO),
    new Hito(5, 1170, 365, 30, EstadoHito.BLOQUEADO)
  };

  // Solo las dos primeras pantallas están disponibles en este bloque.
  void dibujar() {
    boolean sobreBoton = false;
    switch (estado) {
    case INICIO:
      dibujarInicio();
      comenzar.dibujar();
      sobreBoton = comenzar.bajoCursor();
      break;
    case CAMINO:
      dibujarCamino(hitos);
      break;
    }
    cursor(sobreBoton ? HAND : ARROW);
  }

  // Las pulsaciones pertenecen únicamente a la pantalla actual.
  void pulsarRaton() {
    if (estado == EstadoJuego.INICIO) comenzar.pulsar();
  }

  // La transición se realiza una sola vez al completar el clic.
  void soltarRaton() {
    if (estado == EstadoJuego.INICIO && comenzar.soltar()) {
      estado = EstadoJuego.CAMINO;
    }
  }
}