// Pantallas previstas para el recorrido completo de la partida.
enum EstadoJuego {
  INICIO, CAMINO, INSTRUCCIONES, MEMORIZACION, RECUPERACION, RESULTADO
}

// Coordina la pantalla activa y dirige las entradas del ratón.
class Juego {
  private EstadoJuego estado = EstadoJuego.INICIO;
  private Boton comenzar = new Boton(390, 495, 270, 64, "Comenzar", true);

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
      dibujarCamino();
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