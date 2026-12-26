// Pantallas previstas para el recorrido completo de la partida.
enum EstadoJuego {
  INICIO, CAMINO, INSTRUCCIONES, MEMORIZACION, RECUPERACION, RESULTADO
}

// Coordina la pantalla activa y dirige las entradas del ratón.
class Juego {
  private EstadoJuego estado = EstadoJuego.INICIO;
  private Boton comenzar = new Boton(390, 495, 270, 64, "Comenzar", true);

  private final Boton estoyPreparado = new Boton(640, 628, 400, 58, "Comenzar a memorizar", true);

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
  private int faseActual = 1;
  private int fasesCompletadas;
  private int recuerdosResueltosEnFase;

  private final Recuerdo[] recuerdos;
  private Recuerdo[] ordenRecuerdos;
  private boolean primeraVista;
  private Tarjeta[] tarjetas;
  private final Boton solicitarPista = new Boton(1069, 625, 258, 54, "Solicitar pista", false);
  private final int DURACION_MEMORIA_MS = 40000;
  private final Temporizador relojMemoria = new Temporizador(DURACION_MEMORIA_MS);
  private final Boton terminarObservacion = new Boton(1046, 625, 320, 56, "Estoy preparado", true);

  Juego() {
    recuerdos = cargarRecuerdos(TOTAL_FASES * RECUERDOS_POR_FASE);

    actualizarHitos();
  }

  // Fisher-Yates sobre una copia para mantener intactos el CSV y sus identificadores.
  private Recuerdo[] mezclarRecuerdos() {
    Recuerdo[] mezcla = recuerdos.clone();
    for (int i = mezcla.length - 1; i > 0; i--) {
      int otro = int(random(i + 1));
      Recuerdo temporal = mezcla[i];
      mezcla[i] = mezcla[otro];
      mezcla[otro] = temporal;
    }

    return mezcla;
  }

  // Los números y las posiciones quedan fijos, solo cambia la asociación.
  private Tarjeta[] crearTarjetas(Recuerdo[] mezcla) {
    int columnas = 5;
    int ancho = 216;
    int alto = 200;
    int espacio = 13;
    int margen = (width - columnas * ancho - (columnas - 1) * espacio) / 2;
    Tarjeta[] tablero = new Tarjeta[recuerdos.length];
    for (int i = 0; i < tablero.length; i++) {
      int x = margen + (i % columnas) * (ancho + espacio);
      int y = 161 + (i / columnas) * (alto + espacio);
      tablero[i] = new Tarjeta(i + 1, mezcla[i], x, y, ancho, alto);
    }
    return tablero;
  }

  // Restablece el recorrido sin decidir desde qué pantalla se inicia la partida.
  void reiniciarProgreso() {
    // Dos repartos independientes, una sola vez al comenzar cada partida.
    tarjetas = crearTarjetas(mezclarRecuerdos());
    ordenRecuerdos = mezclarRecuerdos();
    relojMemoria.reiniciar();
    primeraVista = true;
    terminarObservacion.establecerHabilitado(false);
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

  // Una única salida para el clic y el fin del tiempo, incluso si coinciden.
  private void finalizarMemorizacion() {
    if (estado != EstadoJuego.MEMORIZACION) return;
    relojMemoria.detener();
    terminarObservacion.establecerHabilitado(false);
    for (Tarjeta tarjeta : tarjetas) tarjeta.ocultar();
    estado = EstadoJuego.RECUPERACION;
  }

  // Consultar el turno no consume el recuerdo ni modifica la secuencia.
  Recuerdo obtenerRecuerdoActual() {
    if (estado != EstadoJuego.RECUPERACION) return null;
    int indice = (faseActual - 1) * RECUERDOS_POR_FASE + recuerdosResueltosEnFase;
    return ordenRecuerdos[indice];
  }

  // El ID permanente vincula el relato con su foto, sea cual sea el número visible.
  Tarjeta obtenerTarjetaCorrecta() {
    Recuerdo actual = obtenerRecuerdoActual();
    if (actual == null) return null;
    for (Tarjeta tarjeta : tarjetas) {
      if (tarjeta.recuerdo.id == actual.id) return tarjeta;
    }
    return null;
  }

  // El botón deshabilitado solo se dibuja, sin recibir eventos del ratón.
  private void mostrarRecuperacion() {
    String indicador = "Fase " + faseActual + " de " + TOTAL_FASES
      + " · Recuerdo " + (recuerdosResueltosEnFase + 1) + " de " + RECUERDOS_POR_FASE;
    dibujarRecuperacion(tarjetas, indicador, obtenerRecuerdoActual().recuerdo);
    solicitarPista.dibujar();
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
      if (relojMemoria.haFinalizado()) {
        finalizarMemorizacion();
        mostrarRecuperacion();
        break;
      }
      dibujarMemorizacion(tarjetas);
      if (tarjetas.length > 0) {
        // Iniciar tras dibujar las fotos evita consumir tiempo en instrucciones.
        if (primeraVista) {
          relojMemoria.iniciar();
          terminarObservacion.establecerHabilitado(true);
          primeraVista = false;
        }
        dibujarTiempoMemoria(relojMemoria.tiempoRestante(), DURACION_MEMORIA_MS);

        terminarObservacion.dibujar();
        sobreControl = terminarObservacion.bajoCursor();
      }
      break;
    case RECUPERACION:
      mostrarRecuperacion();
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
    } else if (estado == EstadoJuego.MEMORIZACION) {
      terminarObservacion.pulsar();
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
    } else if (estado == EstadoJuego.MEMORIZACION && terminarObservacion.soltar()) {
      finalizarMemorizacion();
    }
  }
}