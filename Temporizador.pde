// Cuenta atrás en milisegundos. La duración no depende de la tasa de fotogramas.
class Temporizador {
  private final int duracionInicial;
  private int saldo;
  private int inicio;
  private boolean enMarcha;

  Temporizador(int duracionMs) {
    duracionInicial = max(0, duracionMs);
    reiniciar();
  }

  // Inicia o reanuda sin perder el tiempo ya consumido.
  void iniciar() {
    if (enMarcha || saldo == 0) return;
    inicio = millis();
    enMarcha = true;
  }

  // Congela el saldo hasta que se reanude la cuenta.
  void detener() {
    saldo = tiempoRestante();
    enMarcha = false;
  }

  // Deja el reloj preparado, pero detenido.
  void reiniciar() {
    inicio = 0;
    saldo = duracionInicial;
    enMarcha = false;
  }

  int tiempoRestante() {
    if (!enMarcha) return saldo;
    return max(0, saldo - (millis() - inicio));
  }

  boolean haFinalizado() {
    return tiempoRestante() == 0;
  }

  // Conserva el estado de marcha o pausa al ampliar el tiempo.
  void agregarTiempo(int extraMs) {
    if (extraMs <= 0) return;
    boolean continuar = enMarcha;
    detener();
    saldo += extraMs;
    if (continuar) iniciar();
  }
}