// Pantallas previstas para el recorrido completo de la partida.
enum EstadoJuego {
  INICIO, CAMINO, INSTRUCCIONES, MEMORIZACION, RECUPERACION, RESULTADO
}

// Coordina la pantalla activa y dirige las entradas del ratón.
class Juego {
  private EstadoJuego estado = EstadoJuego.INICIO;
  private Boton comenzar = new Boton(390, 495, 270, 64, "Comenzar", true);

  private final Boton estoyPreparado = new Boton(640, 628, 320, 58, "Estoy preparado", true);

  // Posiciones iniciales sobre el sendero para el lienzo de 1280 × 720.
  private final Hito[] hitos = {
    new Hito(1, 120, 318, 30, EstadoHito.ACTIVO),
    new Hito(2, 350, 420, 30, EstadoHito.BLOQUEADO),
    new Hito(3, 625, 485, 30, EstadoHito.BLOQUEADO),
    new Hito(4, 890, 300, 30, EstadoHito.BLOQUEADO),
    new Hito(5, 1170, 365, 30, EstadoHito.BLOQUEADO)
  };

  // La numeración de las fases empieza en 1 y los índices del array en 0.
  private final int TOTAL_FASES = hitos.length;
  private final int RECUERDOS_POR_FASE = 2;
  private int faseActual;
  private int fasesCompletadas;
  private int recuerdosResueltosEnFase;

  private final Recuerdo[] recuerdos;
  private final Tarjeta[] tarjetas;

  Juego() {
    recuerdos = cargarRecuerdos(TOTAL_FASES * RECUERDOS_POR_FASE);
    tarjetas = crearTarjetas();
    reiniciarProgreso();
  }

  // Orden provisional del CSV. Cada posición recibe su propio número visible.
  private Tarjeta[] crearTarjetas() {
    int columnas = 5;
    int ancho = 216;
    int alto = 200;
    int espacio = 13;
    int margen = (width - columnas * ancho - (columnas - 1) * espacio) / 2;
    Tarjeta[] tablero = new Tarjeta[recuerdos.length];
    for (int i = 0; i < tablero.length; i++) {
      int x = margen + (i % columnas) * (ancho + espacio);
      int y = 161 + (i / columnas) * (alto + espacio);
      tablero[i] = new Tarjeta(i + 1, recuerdos[i], x, y, ancho, alto);
    }
    return tablero;
  }

  // Restablece el recorrido sin decidir desde qué pantalla se inicia la partida.
  void reiniciarProgreso() {
    faseActual = 1;
    fasesCompletadas = 0;
    recuerdosResueltosEnFase = 0;
    actualizarHitos();
  }

  // Al terminar el recorrido los cinco hitos quedan completados.
  private void actualizarHitos() {
    for (int i = 0; i < TOTAL_FASES; i++) {
      int fase = i + 1;
      if (fase <= fasesCompletadas) {
        hitos[i].establecerEstado(EstadoHito.COMPLETADO);
      } else if (fase == faseActual) {
        hitos[i].establecerEstado(EstadoHito.ACTIVO);
      } else {
        hitos[i].establecerEstado(EstadoHito.BLOQUEADO);
      }
    }
  }

  // Llamar una vez al finalizar cada turno, tras los mensajes y animaciones.
  // Los aciertos, errores y tiempos agotados cuentan igual para el recorrido.
  void registrarRecuerdoResuelto() {
    if (estado != EstadoJuego.RECUPERACION) return;

    recuerdosResueltosEnFase++;
    // Tras el primer recuerdo seguimos en recuperación para el segundo.
    if (recuerdosResueltosEnFase < RECUERDOS_POR_FASE) return;

    fasesCompletadas++;
    if (fasesCompletadas == TOTAL_FASES) {
      estado = EstadoJuego.RESULTADO;
    } else {
      faseActual++;
      recuerdosResueltosEnFase = 0;
      estado = EstadoJuego.CAMINO;
    }
    actualizarHitos();
  }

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
      sobreControl = hitos[faseActual - 1].activoBajoCursor();
      break;
    case INSTRUCCIONES:
      dibujarInstrucciones();
      estoyPreparado.dibujar();
      sobreControl = estoyPreparado.bajoCursor();
      break;
    case MEMORIZACION:
      dibujarMemorizacion(tarjetas);
      break;
    }
    cursor(sobreControl ? HAND : ARROW);
  }

  // Solo el control de la pantalla visible recibe la pulsación.
  void pulsarRaton() {
    if (estado == EstadoJuego.INICIO) {
      comenzar.pulsar();
    } else if (estado == EstadoJuego.CAMINO) {
      hitos[faseActual - 1].pulsar();
    } else if (estado == EstadoJuego.INSTRUCCIONES) {
      estoyPreparado.pulsar();
    }
  }

  // Las instrucciones y la memorización se reservan para el primer acceso.
  void soltarRaton() {
    if (estado == EstadoJuego.INICIO && comenzar.soltar()) {
      reiniciarProgreso();
      estado = EstadoJuego.CAMINO;
    } else if (estado == EstadoJuego.CAMINO && hitos[faseActual - 1].soltar()) {
      estado = faseActual == 1 ? EstadoJuego.INSTRUCCIONES : EstadoJuego.RECUPERACION;
    } else if (estado == EstadoJuego.INSTRUCCIONES && estoyPreparado.soltar()) {
      estado = EstadoJuego.MEMORIZACION;
    }
  }
}