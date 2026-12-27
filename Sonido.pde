// Gestiona una sola pista ambiental durante toda la ejecución del juego.
class Sonido {
  final String RUTA_MUSICA = "sonidos/musica_ambiental.mp3";
  // Amplitud inicial del 15 % para dejar espacio a los futuros efectos.
  final float VOLUMEN_MUSICA = 0.15f;
  SoundFile musica;

  // Se llama una vez en setup. Un fallo de audio permite seguir jugando.
  void cargarMusica(PApplet aplicacion) {
    if (musica != null) return;
    if (!aplicacion.dataFile(RUTA_MUSICA).isFile()) {
      println("No se encuentra la música en data/" + RUTA_MUSICA);
      return;
    }
    try {
      // No necesitamos guardar otra referencia en la caché de Sound.
      musica = new SoundFile(aplicacion, RUTA_MUSICA, false);
      if (musica.frames() <= 0) {
        println("La pista no contiene audio reproducible: " + RUTA_MUSICA);
        liberar();
        return;
      }
    } catch (RuntimeException | LinkageError fallo) {
      println("No se pudo cargar " + RUTA_MUSICA + ": " + fallo);
      liberar();
    }
  }

  // Inicia el bucle solo si la pista está disponible y detenida.
  void iniciarMusica() {
    try {
      if (musica == null || estaSonando()) return;
      // loop() inicializa la amplitud del reproductor antes de aplicar el volumen.
      musica.loop();
      establecerVolumen(VOLUMEN_MUSICA);
    } catch (RuntimeException | LinkageError fallo) {
      println("No se pudo reproducir " + RUTA_MUSICA + ": " + fallo);
      liberar();
    }
  }

  // Limita la amplitud al intervalo admitido por el juego.
  void establecerVolumen(float volumen) {
    if (musica != null) musica.amp(constrain(volumen, 0, 1));
  }

  // Consulta el estado real de la pista sin duplicarlo en una variable.
  boolean estaSonando() {
    return musica != null && musica.isPlaying();
  }

  // Detiene la pista sin tener que volver a cargarla.
  void detenerMusica() {
    if (musica != null) musica.stop();
  }

  // Suelta la referencia incluso si el dispositivo de audio ha fallado.
  void liberar() {
    try {
      detenerMusica();
    } catch (RuntimeException | LinkageError fallo) {
      println("Error al detener la música: " + fallo);
    } finally {
      musica = null;
    }
  }
}
