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

  // Solo los controles interactivos de la pantalla visible muestran la mano.
  void dibujar() {
    boolean sobreControl = false;
    switch (estado) {
    case INICIO:
      dibujarInicio();
      comenzar.dibujar();
      sobreControl = comenzar.bajoCursor();
      break;
    case CAMINO:
      dibujarCamino(hitos);
      for (Hito hito : hitos) {
        if (hito.activoBajoCursor()) {
          sobreControl = true;
          break;
        }
      }
      break;
    case INSTRUCCIONES:
      dibujarInstrucciones();
      break;
    }
    cursor(sobreControl ? HAND : ARROW);
  }

  // Cada pulsación se dirige únicamente a la pantalla visible.
  void pulsarRaton() {
    if (estado == EstadoJuego.INICIO) {
      comenzar.pulsar();
    } else if (estado == EstadoJuego.CAMINO) {
      for (Hito hito : hitos) {
        hito.pulsar();
      }
    }
  }

  // Solo el primer hito abre las instrucciones en esta etapa del juego.
  void soltarRaton() {
    if (estado == EstadoJuego.INICIO) {
      if (comenzar.soltar()) estado = EstadoJuego.CAMINO;
    } else if (estado == EstadoJuego.CAMINO) {
      for (Hito hito : hitos) {
        if (hito.soltar() && hito == hitos[0]) {
          estado = EstadoJuego.INSTRUCCIONES;
          return;
        }
      }
    }
  }
}