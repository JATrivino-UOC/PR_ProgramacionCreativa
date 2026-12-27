// Pantallas previstas para el recorrido completo de la partida.
enum EstadoJuego {
  INICIO, CAMINO, INSTRUCCIONES, MEMORIZACION, RECUPERACION, RESULTADO
}

// El resultado pertenece al recuerdo preguntado, incluso al fallar.
enum ResultadoRecuerdo {
  PENDIENTE, RECUPERADO, NO_RECUPERADO
}

// El reloj solo corre mientras el jugador puede responder.
enum EstadoTurno {
  POR_PRESENTAR, EN_CURSO, REVELANDO, RESPUESTA, RECUPERANDO_MEMORIA, OCULTANDO, TIEMPO_AGOTADO
}

// Coordina la pantalla activa y dirige las entradas del ratón.
class Juego {
  private EstadoJuego estado = EstadoJuego.INICIO;
  private Boton comenzar = new Boton(390, 495, 270, 64, "Comenzar", true);
  // Con ancho y alto iguales, la zona redondeada de Boton es circular.
  // Centros comunes al dibujo y al clic, con margen respecto al marco ornamental.
  private final Boton musica = new Boton(1123, 88, 42, 42, "", true);
  private final Boton efectos = new Boton(1175, 88, 42, 42, "", true);
  private Boton sonidoPulsado;

  // Estos controles solo reciben eventos en RESULTADO.
  private final Boton volverAJugar = new Boton(694, 631, 260, 54, "Volver a jugar", true);
  private final Boton salir = new Boton(966, 631, 220, 54, "Salir", true);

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
  private final java.util.HashMap<Integer, ResultadoRecuerdo> resultados = new java.util.HashMap<Integer, ResultadoRecuerdo>();
  private int aciertos;
  private Tarjeta pulsada;
  private Tarjeta seleccionada;
  private final int DURACION_TURNO_MS = 30000;
  private final int EXTRA_PISTA_MS = 15000;
  private final Temporizador relojRecuperacion = new Temporizador(DURACION_TURNO_MS);
  private EstadoTurno turno = EstadoTurno.POR_PRESENTAR;
  private boolean pistaUsada;
  private boolean pistaVisible;
  private final int CANTIDAD_PARTICULAS = 45;
  private final int INTERVALO_EMISION_MS = 10;
  private final int LIMITE_EFECTO_MS = 1900;
  private final PVector centroRetrato = new PVector(250, 334);
  private final ArrayList<Particula> particulas = new ArrayList<Particula>();
  // El contador de aciertos determina el valor real. Este valor solo se dibuja.
  private float porcentajeVisual;
  private int inicioRecuperacion;
  private final int DURACION_RECUPERACION_MS = 700;
  private int inicioRespuesta;
  private final int DURACION_RESPUESTA_MS = 1500;
  private boolean primeraVista;
  private boolean cerrandoMemorizacion;
  private Tarjeta[] tarjetas;
  private final Boton solicitarPista = new Boton(1069, 625, 258, 54, "Solicitar pista", false);
  private final int DURACION_MEMORIA_MS = 40000;
  private final Temporizador relojMemoria = new Temporizador(DURACION_MEMORIA_MS);
  private final Boton terminarObservacion = new Boton(1046, 625, 320, 56, "Estoy preparado", true);

  Juego() {
    recuerdos = cargarRecuerdos(TOTAL_FASES * RECUERDOS_POR_FASE);

    reiniciarPartida();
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

  // RECUPERACION y RESULTADO consultan el mismo contador, sin guardar otro total.
  int porcentajeMemoria() {
    return constrain(aciertos * 10, 0, 100);
  }

  // Punto común de la primera partida y de «Volver a jugar». Se reutilizan las fotos cargadas.
  private void reiniciarPartida() {
    // Dos mezclas independientes. Las tarjetas nuevas nacen en reposo,
    // sin volteos ni vibración, y conservan los recuerdos originales del CSV.
    tarjetas = crearTarjetas(mezclarRecuerdos());
    ordenRecuerdos = mezclarRecuerdos();
    // Memoria, transición del retrato y avisos del turno anterior.
    resultados.clear();
    for (Recuerdo recuerdo : recuerdos) {
      resultados.put(recuerdo.id, ResultadoRecuerdo.PENDIENTE);
    }
    aciertos = 0;
    porcentajeVisual = porcentajeMemoria();
    inicioRecuperacion = 0;
    personaje.reiniciarRetrato();
    turno = EstadoTurno.POR_PRESENTAR;
    particulas.clear();
    inicioRespuesta = 0;
    // Ningún reloj corre hasta que se presenta su pantalla.
    solicitarPista.establecerTexto("Solicitar pista");
    pistaUsada = false;
    pistaVisible = false;
    relojRecuperacion.reiniciar();
    solicitarPista.establecerHabilitado(false);
    pulsada = null;
    seleccionada = null;
    relojMemoria.reiniciar();
    primeraVista = true;
    cerrandoMemorizacion = false;
    terminarObservacion.establecerHabilitado(false);
    faseActual = 1;
    fasesCompletadas = 0;
    recuerdosResueltosEnFase = 0;
    actualizarHitos();
    estado = EstadoJuego.INICIO;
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

  // El índice empieza en cero. Cuenta los relatos presentados en esa fase
  // por su ID permanente, independientemente de las tarjetas elegidas.
  private int recuperadosEnFase(int indiceFase) {
    int inicio = indiceFase * RECUERDOS_POR_FASE;
    int total = 0;
    for (int i = inicio; i < inicio + RECUERDOS_POR_FASE; i++) {
      if (resultados.get(ordenRecuerdos[i].id) == ResultadoRecuerdo.RECUPERADO) total++;
    }
    return total;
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
    if (estado != EstadoJuego.MEMORIZACION || cerrandoMemorizacion) return;
    cerrandoMemorizacion = true;
    relojMemoria.detener();
    terminarObservacion.establecerHabilitado(false);
    int ahora = millis();
    for (Tarjeta tarjeta : tarjetas) tarjeta.iniciarVolteo(false, ahora);
    sonido.reproducir(Efecto.VOLTEO);
  }

  // Solo se cambia de pantalla cuando todas han recuperado su anchura.
  private void actualizarMemorizacion() {
    if (!cerrandoMemorizacion && relojMemoria.haFinalizado()) finalizarMemorizacion();
    if (!cerrandoMemorizacion) return;
    int ahora = millis();
    boolean terminado = true;
    for (Tarjeta tarjeta : tarjetas) {
      tarjeta.actualizarVolteo(ahora);
      if (!tarjeta.volteoFinalizado()) terminado = false;
    }
    if (terminado) {
      // El audio del giro dura algo más que la animación conjunta.
      sonido.detenerEfectos();
      cerrandoMemorizacion = false;
      estado = EstadoJuego.RECUPERACION;
    }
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

  // Una tarjeta recuperada queda bloqueada aunque cambie la fase.
  private boolean recuperada(Tarjeta tarjeta) {
    return resultados.get(tarjeta.recuerdo.id) == ResultadoRecuerdo.RECUPERADO;
  }

  // Durante la respuesta ninguna tarjeta admite eventos ni iluminación.
  private Tarjeta tarjetaBajoCursor() {
    if (turno != EstadoTurno.EN_CURSO || relojRecuperacion.haFinalizado()) return null;
    for (Tarjeta tarjeta : tarjetas) {
      if (!recuperada(tarjeta) && tarjeta.bajoCursorRecuperacion()) return tarjeta;
    }
    return null;
  }

  // Solo cuenta un clic que empieza y termina sobre la misma tarjeta.
  private void confirmarRespuesta() {
    Tarjeta elegida = pulsada;
    pulsada = null;
    if (elegida == null || elegida != tarjetaBajoCursor()) return;

    Recuerdo actual = obtenerRecuerdoActual();
    if (resultados.get(actual.id) != ResultadoRecuerdo.PENDIENTE) return;
    relojRecuperacion.detener();
    if (relojRecuperacion.haFinalizado()) {
      agotarTiempo();
      return;
    }
    seleccionada = elegida;
    if (elegida.recuerdo.id == actual.id) {
      resultados.put(actual.id, ResultadoRecuerdo.RECUPERADO);
      aciertos++;
      sonido.reproducir(Efecto.ACIERTO);
      // Preparar el filtro una vez. La nueva foto sigue oculta durante el viaje.
      personaje.prepararTransicion(porcentajeMemoria());
      solicitarPista.establecerHabilitado(false);
      turno = EstadoTurno.REVELANDO;
      elegida.iniciarViaje(true, millis());
      sonido.reproducir(Efecto.VOLTEO);
      return;
    } else {
      resultados.put(actual.id, ResultadoRecuerdo.NO_RECUPERADO);
    }
    // La vibración se amortigua dentro del aviso rojo, sin revelar la foto.
    elegida.iniciarVibracion(millis());
    sonido.reproducir(Efecto.ERROR);
    iniciarAviso(EstadoTurno.RESPUESTA);
  }

  // Se llama únicamente al presentar el relato, nunca al entrar en CAMINO.
  private void iniciarTurno() {
    relojRecuperacion.reiniciar();
    relojRecuperacion.iniciar();
    turno = EstadoTurno.EN_CURSO;
    solicitarPista.establecerHabilitado(!pistaUsada);
  }

  // La ayuda pertenece a la partida. Su texto solo dura el turno actual.
  private void usarPista() {
    if (pistaUsada || turno != EstadoTurno.EN_CURSO) return;
    if (relojRecuperacion.haFinalizado()) {
      agotarTiempo();
      return;
    }
    relojRecuperacion.agregarTiempo(EXTRA_PISTA_MS);
    sonido.reproducir(Efecto.BOTON);
    solicitarPista.establecerTexto("Pista utilizada");
    pistaUsada = true;
    pistaVisible = true;
    solicitarPista.establecerHabilitado(false);
  }

  // Cancela también cualquier pulsación iniciada antes del vencimiento.
  private void iniciarAviso(EstadoTurno aviso) {
    turno = aviso;
    inicioRespuesta = millis();
    pulsada = null;
    solicitarPista.establecerHabilitado(false);
  }

  // El clic y el dibujo pueden detectar el vencimiento en el mismo fotograma.
  private void agotarTiempo() {
    if (turno != EstadoTurno.EN_CURSO) return;
    relojRecuperacion.detener();
    resultados.put(obtenerRecuerdoActual().id, ResultadoRecuerdo.NO_RECUPERADO);
    iniciarAviso(EstadoTurno.TIEMPO_AGOTADO);
    sonido.reproducir(Efecto.TIEMPO_AGOTADO);
  }

  // Solo se ejecuta en la transición del viaje de ida a la exposición.
  private void emitirParticulas() {
    sonido.reproducir(Efecto.PARTICULAS);
    for (int i = 0; i < CANTIDAD_PARTICULAS; i++) {
      int instante = inicioRespuesta + i * INTERVALO_EMISION_MS;
      particulas.add(new Particula(seleccionada.puntoEnFotografia(), centroRetrato, instante));
    }
  }

  // El recorrido inverso permite borrar sin saltar elementos.
  private void actualizarParticulas(int ahora) {
    if (ahora - inicioRespuesta >= LIMITE_EFECTO_MS) {
      particulas.clear();
      return;
    }
    for (int i = particulas.size() - 1; i >= 0; i--) {
      Particula luz = particulas.get(i);
      luz.actualizar(ahora);
      if (luz.finalizada()) particulas.remove(i);
    }
  }

  // La colección incluye también las luces pendientes de emisión. Su vaciado
  // normal o por seguridad activa una única transición, incluso con FPS bajos.
  private void actualizarAcierto(int ahora) {
    if (turno == EstadoTurno.RESPUESTA) {
      actualizarParticulas(ahora);
      if (!particulas.isEmpty()) return;
      turno = EstadoTurno.RECUPERANDO_MEMORIA;
      sonido.reproducir(Efecto.RECUPERACION);
      inicioRecuperacion = ahora;
    }

    // Smoothstep empieza y termina con velocidad nula. El destino siempre
    // se obtiene de los aciertos, sin sumar incrementos entre fotogramas.
    float t = constrain((ahora - inicioRecuperacion) / float(DURACION_RECUPERACION_MS), 0, 1);
    float avance = t * t * (3 - 2 * t);
    int meta = porcentajeMemoria();
    porcentajeVisual = t >= 1 ? meta : lerp(meta - 10, meta, avance);
    personaje.actualizarTransicion(avance);

    // La exposición y la recuperación se solapan. No se añade otra pausa.
    if (t >= 1 && ahora - inicioRespuesta >= DURACION_RESPUESTA_MS) {
      turno = EstadoTurno.OCULTANDO;
      seleccionada.iniciarViaje(false, ahora);
      sonido.reproducir(Efecto.VOLTEO);
    }
  }

  // Acierto: giro de apertura, exposición completa y giro de cierre.
  // Los errores y vencimientos conservan únicamente su aviso de 1,5 segundos.
  private void actualizarRespuesta() {
    if (turno == EstadoTurno.POR_PRESENTAR) return;
    if (turno == EstadoTurno.EN_CURSO) {
      if (relojRecuperacion.haFinalizado()) agotarTiempo();
      return;
    }

    int ahora = millis();
    if (seleccionada != null) seleccionada.actualizarMovimiento(ahora);
    if (turno == EstadoTurno.REVELANDO || turno == EstadoTurno.OCULTANDO) {
      seleccionada.actualizarVolteo(ahora);
      if (!seleccionada.volteoFinalizado() || !seleccionada.movimientoFinalizado()) return;
      if (turno == EstadoTurno.REVELANDO) {
        iniciarAviso(EstadoTurno.RESPUESTA);
        emitirParticulas();
        return;
      }
    } else if (seleccionada != null && recuperada(seleccionada)) {
      actualizarAcierto(ahora);
      return;
    } else if (ahora - inicioRespuesta < DURACION_RESPUESTA_MS) {
      return;
    }

    // Una sola salida para registrar el turno y preparar el siguiente.
    // Evita que las colas de error o recuperación invadan el siguiente relato.
    sonido.detenerEfectos();
    turno = EstadoTurno.POR_PRESENTAR;
    seleccionada = null;
    pistaVisible = false;
    registrarRecuerdoResuelto();
  }

  private boolean mostrarRecuperacion() {
    String indicador = "Fase " + faseActual + " de " + TOTAL_FASES
      + " · Recuerdo " + (recuerdosResueltosEnFase + 1) + " de " + RECUERDOS_POR_FASE;
    Recuerdo actual = obtenerRecuerdoActual();
    dibujarRecuperacion(indicador, actual.recuerdo, pistaVisible ? actual.pista : "",
      turno == EstadoTurno.TIEMPO_AGOTADO, porcentajeVisual);
    if (turno == EstadoTurno.POR_PRESENTAR) iniciarTurno();
    int total = DURACION_TURNO_MS + (pistaVisible ? EXTRA_PISTA_MS : 0);
    dibujarTiempoRecuperacion(relojRecuperacion.tiempoRestante(), total);
    Tarjeta encima = tarjetaBajoCursor();
    for (Tarjeta tarjeta : tarjetas) {
      if (tarjeta == seleccionada) continue;
      tarjeta.dibujarRecuperacion(recuperada(tarjeta), false,
        tarjeta == encima, tarjeta == pulsada);
    }
    solicitarPista.dibujar();
    // Una sola representación de la tarjeta seleccionada, sobre toda la interfaz.
    if (seleccionada != null) {
      seleccionada.dibujarRecuperacion(recuperada(seleccionada), true, false, false);
    }
    // Última capa, por encima de la tarjeta y del retrato.
    for (Particula luz : particulas) luz.dibujar();
    return encima != null || solicitarPista.bajoCursor();
  }

  // Solo los controles interactivos de la pantalla visible muestran la mano.
  void dibujar() {
    if (estado == EstadoJuego.MEMORIZACION) actualizarMemorizacion();
    if (estado == EstadoJuego.RECUPERACION) actualizarRespuesta();
    boolean sobreControl = false;
    switch (estado) {
    case INICIO:
      dibujarInicio();
      comenzar.dibujar();
      sobreControl = comenzar.bajoCursor();
      break;
    case CAMINO:
      dibujarCamino(hitos);
      // Toda fase completada tiene indicador, incluso cuando no hubo aciertos.
      for (int i = 0; i < fasesCompletadas; i++) {
        hitos[i].dibujarIndicador(recuperadosEnFase(i), RECUERDOS_POR_FASE);
      }
      sobreControl = hitos[faseActual - 1].activoBajoCursor();
      break;
    case INSTRUCCIONES:
      dibujarInstrucciones();
      estoyPreparado.dibujar();
      sobreControl = estoyPreparado.bajoCursor();
      break;
    case MEMORIZACION:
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
      sobreControl = mostrarRecuperacion();
      break;
    case RESULTADO:
      dibujarResultado(porcentajeMemoria());
      // El resultado pertenece al ID del relato, independientemente de los
      // errores cometidos al elegir esta tarjeta en otros turnos.
      for (Tarjeta tarjeta : tarjetas) {
        tarjeta.dibujarResultado(recuperada(tarjeta));
      }
      volverAJugar.dibujar();
      salir.dibujar();
      sobreControl = volverAJugar.bajoCursor() || salir.bajoCursor();
      break;
    }
    // Se dibujan al final en las seis pantallas, incluso durante las animaciones.
    musica.dibujarSonido(true, sonido.musicaActivada());
    efectos.dibujarSonido(false, sonido.efectosActivados());
    cursor(sobreControl || musica.bajoCursor() || efectos.bajoCursor() ? HAND : ARROW);
  }

  // Solo el control de la pantalla visible recibe la pulsación.
  void pulsarRaton() {
    // Reservar el clic completo impide que se propague a la pantalla inferior.
    sonidoPulsado = musica.bajoCursor() ? musica : efectos.bajoCursor() ? efectos : null;
    if (sonidoPulsado != null) {
      sonidoPulsado.pulsar();
      return;
    }
    if (estado == EstadoJuego.INICIO) {
      comenzar.pulsar();
    } else if (estado == EstadoJuego.CAMINO) {
      hitos[faseActual - 1].pulsar();
    } else if (estado == EstadoJuego.INSTRUCCIONES) {
      estoyPreparado.pulsar();
    } else if (estado == EstadoJuego.MEMORIZACION) {
      terminarObservacion.pulsar();
    } else if (estado == EstadoJuego.RECUPERACION) {
      if (turno != EstadoTurno.EN_CURSO || relojRecuperacion.haFinalizado()) return;
      solicitarPista.pulsar();
      pulsada = tarjetaBajoCursor();
    } else if (estado == EstadoJuego.RESULTADO) {
      volverAJugar.pulsar();
      salir.pulsar();
    }
  }

  // Las instrucciones y la memorización se reservan para el primer acceso.
  void soltarRaton() {
    // El botón original comprueba si el ratón sigue dentro de su círculo.
    if (sonidoPulsado != null) {
      if (sonidoPulsado.soltar()) {
        if (sonidoPulsado == musica) sonido.activarMusica(!sonido.musicaActivada());
        else sonido.activarEfectos(!sonido.efectosActivados());
      }
      sonidoPulsado = null;
      return;
    }
    if (estado == EstadoJuego.INICIO && comenzar.soltar()) {
      sonido.reproducir(Efecto.BOTON);
      // La distribución ya está preparada desde INICIO.
      estado = EstadoJuego.CAMINO;
    } else if (estado == EstadoJuego.CAMINO && hitos[faseActual - 1].soltar()) {
      sonido.reproducir(Efecto.BOTON);
      estado = faseActual == 1 ? EstadoJuego.INSTRUCCIONES : EstadoJuego.RECUPERACION;
    } else if (estado == EstadoJuego.INSTRUCCIONES && estoyPreparado.soltar()) {
      sonido.reproducir(Efecto.BOTON);
      estado = EstadoJuego.MEMORIZACION;
    } else if (estado == EstadoJuego.MEMORIZACION && terminarObservacion.soltar()) {
      sonido.reproducir(Efecto.BOTON);
      finalizarMemorizacion();
    } else if (estado == EstadoJuego.RECUPERACION) {
      if (turno != EstadoTurno.EN_CURSO) return;
      if (relojRecuperacion.haFinalizado()) agotarTiempo();
      else if (solicitarPista.soltar()) usarPista();
      else confirmarRespuesta();
    } else if (estado == EstadoJuego.RESULTADO) {
      // Consumir ambas pulsaciones cancela también los arrastres entre botones.
      boolean repetir = volverAJugar.soltar();
      boolean cerrar = salir.soltar();
      if (repetir) {
        sonido.detenerEfectos();
        sonido.reproducir(Efecto.BOTON);
        reiniciarPartida();
      } else if (cerrar) {
        sonido.reproducir(Efecto.BOTON);
        // Evita otra acción mientras Processing termina el fotograma y cierra.
        volverAJugar.establecerHabilitado(false);
        salir.establecerHabilitado(false);
        relojMemoria.detener();
        relojRecuperacion.detener();
        exit();
      }
    }
  }
}
