/*
 * La clase Temporizador controla las cuentas atrás en milisegundos.
 * Permite pausar, reanudar, reiniciar y añadir tiempo.
 */

class Temporizador {
  // El saldo es el tiempo disponible al empezar o reanudar la cuenta.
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

  void detener() {
    saldo = tiempoRestante();
    enMarcha = false;
  }

  void reiniciar() {
    inicio = 0;
    saldo = duracionInicial;
    enMarcha = false;
  }

  // El tiempo depende de millis(), aunque cambie la velocidad de dibujo.
  int tiempoRestante() {
    if (!enMarcha) return saldo;
    return max(0, saldo - (millis() - inicio));
  }

  boolean haFinalizado() {
    return tiempoRestante() == 0;
  }

  // Descuenta primero el tiempo consumido y respeta una posible pausa.
  void agregarTiempo(int extraMs) {
    if (extraMs <= 0) return;
    boolean continuar = enMarcha;
    detener();
    saldo += extraMs;
    if (continuar) iniciar();
  }
}
