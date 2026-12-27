/*
 * La clase Sonido gestiona la música y los efectos del juego.
 * Permite activar cada grupo por separado y libera las pistas al cerrar.
 */

// Archivo y volumen de cada efecto.
enum Efecto {
  BOTON("boton", 0.05f),
  VOLTEO("volteo", 0.65f),
  REBOTE("rebote", 0.45f),
  ACIERTO("acierto", 0.80f),
  ERROR("error", 0.65f),
  PARTICULAS("particulas", 0.60f),
  RECUPERACION("recuperacion", 0.75f),
  TIEMPO_AGOTADO("tiempo_agotado", 0.65f);

  final String ruta;
  final float volumen;

  Efecto(String nombre, float volumen) {
    ruta = "sonidos/" + nombre + ".mp3";
    this.volumen = volumen;
  }
}

class Sonido {
  final String RUTA_MUSICA = "sonidos/musica_ambiental.mp3";
  // Amplitud inicial del 15 % para dejar espacio a los efectos sonoros.
  final float VOLUMEN_MUSICA = 0.15f;
  SoundFile musica;
  final HashMap<Efecto, SoundFile> efectos = new HashMap<Efecto, SoundFile>();

  // Al volver a jugar se mantienen las preferencias de sonido.
  private boolean musicaActiva = true;
  private boolean efectosActivos = true;

  // La pista sigue avanzando en silencio sin perder la posición del bucle.
  void activarMusica(boolean activa) {
    musicaActiva = activa;
    actualizarVolumenMusica();
  }

  boolean musicaActivada() {
    return musicaActiva;
  }

  // Al reactivar los efectos solo sonarán eventos nuevos.
  void activarEfectos(boolean activos) {
    efectosActivos = activos;
    if (!activos) detenerEfectos();
  }

  boolean efectosActivados() {
    return efectosActivos;
  }
  // Música y efectos se cargan sin caché y se validan antes de usarlos.
  private SoundFile cargarPista(PApplet aplicacion, String ruta) {
    SoundFile pista = null;
    try {
      if (!aplicacion.dataFile(ruta).isFile()) {
        println("No se encuentra data/" + ruta);
        return null;
      }
      pista = new SoundFile(aplicacion, ruta, false);
      if (pista.frames() > 0) return pista;
      println("Sin audio reproducible en " + ruta);
    } catch (RuntimeException | LinkageError fallo) {
      println("No se pudo cargar " + ruta + ": " + fallo);
    }
    if (pista != null) detenerPista(pista);
    return null;
  }

  // Si falla un dispositivo, el resto de pistas todavía pueden detenerse.
  private void detenerPista(SoundFile pista) {
    try {
      pista.stop();
    } catch (RuntimeException | LinkageError fallo) {
      println("Error al detener la pista: " + fallo);
    }
  }

  // Precarga independiente para que un archivo defectuoso no afecte a los demás.
  void cargarEfectos(PApplet aplicacion) {
    for (Efecto efecto : Efecto.values()) {
      if (efectos.containsKey(efecto)) continue;
      SoundFile pista = cargarPista(aplicacion, efecto.ruta);
      if (pista != null) efectos.put(efecto, pista);
    }
  }

  // Repetir un efecto lo reinicia sin interrumpir los demás.
  void reproducir(Efecto efecto) {
    if (!efectosActivos) return;
    SoundFile pista = efectos.get(efecto);
    if (pista == null) return;
    try {
      if (pista.isPlaying()) pista.stop();
      // Sound 2.4.0 restablece el volumen al empezar. Hay que ajustarlo después de play().
      pista.play();
      pista.amp(efecto.volumen);
    } catch (RuntimeException | LinkageError fallo) {
      println("No se pudo reproducir " + efecto.ruta + ": " + fallo);
    }
  }

  // Corta los efectos del turno anterior sin interrumpir la música.
  void detenerEfectos() {
    for (SoundFile pista : efectos.values()) detenerPista(pista);
  }

  // Se llama una vez en setup. Un fallo de audio permite seguir jugando.
  void cargarMusica(PApplet aplicacion) {
    if (musica == null) musica = cargarPista(aplicacion, RUTA_MUSICA);
  }

  // Inicia el bucle solo si la pista está disponible y detenida.
  void iniciarMusica() {
    try {
      if (musica == null || estaSonando()) return;
      // loop() inicializa la amplitud del reproductor antes de aplicar el volumen.
      musica.loop();
      actualizarVolumenMusica();
    } catch (RuntimeException | LinkageError fallo) {
      println("No se pudo reproducir " + RUTA_MUSICA + ": " + fallo);
      liberarMusica();
    }
  }

  // Silenciar el bucle conserva la posición de reproducción.
  private void actualizarVolumenMusica() {
    if (musica != null) musica.amp(musicaActiva ? VOLUMEN_MUSICA : 0);
  }

  boolean estaSonando() {
    return musica != null && musica.isPlaying();
  }

  // Suelta la referencia incluso si el dispositivo de audio ha fallado.
  void liberarMusica() {
    if (musica != null) detenerPista(musica);
    musica = null;
  }

  // El cierre de Processing libera todas las pistas cargadas sin caché.
  void liberar() {
    detenerEfectos();
    efectos.clear();
    liberarMusica();
  }
}
