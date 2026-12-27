/*
 * La clase Tarjeta asocia un número del tablero con un recuerdo.
 * Dibuja las dos caras y simula el volteo, los rebotes y la vibración.
 */

class Tarjeta {
  // Márgenes de la imagen compartidos con el origen de las partículas.
  private final int MARGEN_FOTO = 7;
  private final int RESERVA_PIE = 48;
  private final int RESERVA_PIE_COMPACTO = 34;

  // Durante el volteo solo cambia la escala horizontal del dibujo.
  private boolean visible = true;
  private final int DURACION_VOLTEO_MS = 800;
  private int inicioVolteo;
  private boolean girando;
  private boolean destinoVisible;
  private float escalaHorizontal = 1;

  // El dibujo y el clic usan la misma casilla en recuperación.
  private final float rx, ry;
  private final float anchoRec = 140, altoRec = 103;

  // El muelle trabaja con píxeles, segundos y una unidad de masa.
  // La tarjeta oscila al ir al centro y frena más al volver a su casilla.
  // La amortiguación crítica evita que el tamaño oscile.
  private final float MASA = 1;
  private final float K_MUELLE = 144;
  private final float C_IDA = 10.5, C_VUELTA = 16.5, C_TAMANO = 24;
  private final float K_ERROR = 2500, C_ERROR = 16, IMPULSO_ERROR = 270;
  private final int PASOS_POR_SEGUNDO = 120;
  private final float PASO = 1.0 / PASOS_POR_SEGUNDO;
  private final float TOL_POS = 0.25, TOL_VEL = 2.5;
  private final int LIMITE_MS = 2500;
  private final PVector origen, posicion, objetivo, tamano, tamanoObjetivo;
  private final PVector velocidad = new PVector();
  private boolean rebotePendiente;
  private final PVector velocidadTamano = new PVector();
  private boolean moviendo, vibrando;
  private float amortiguacion;
  private int inicioMovimiento, pasosIntegrados;

  // El número identifica la casilla. El ID del recuerdo identifica la respuesta.
  final int numero;
  final Recuerdo recuerdo;
  final float x, y, ancho, alto;

  // Las coordenadas de cada cuadrícula parten de la esquina superior izquierda.
  Tarjeta(int numero, Recuerdo recuerdo, float x, float y, float ancho, float alto) {
    this.numero = numero;
    rx = 450 + ((numero - 1) % 5) * 152;
    ry = 360 + ((numero - 1) / 5) * 115;
    // Cada partida crea tarjetas nuevas en reposo en su casilla.
    origen = new PVector(rx + anchoRec / 2, ry + altoRec / 2);
    posicion = origen.copy();
    objetivo = origen.copy();
    tamano = new PVector(anchoRec, altoRec);
    tamanoObjetivo = tamano.copy();
    this.recuerdo = recuerdo;
    this.x = x;
    this.y = y;
    this.ancho = ancho;
    this.alto = alto;
  }

  // La ida y el regreso comparten la física y el reloj del volteo.
  void iniciarViaje(boolean ida, int ahora) {
    rebotePendiente = ida;
    if (ida) {
      objetivo.set(640, 360);
      tamanoObjetivo.set(320, 240);
    } else {
      objetivo.set(origen);
      tamanoObjetivo.set(anchoRec, altoRec);
    }
    amortiguacion = ida ? C_IDA : C_VUELTA;
    iniciarMovimiento(ahora, false);
    iniciarVolteo(ida, ahora);
  }

  // Un impulso horizontal en px/s hace vibrar la tarjeta alrededor de su casilla.
  void iniciarVibracion(int ahora) {
    objetivo.set(origen);
    tamanoObjetivo.set(anchoRec, altoRec);
    rebotePendiente = false;
    amortiguacion = C_ERROR;
    iniciarMovimiento(ahora, true);
    velocidad.x = IMPULSO_ERROR;
  }

  private void iniciarMovimiento(int ahora, boolean error) {
    moviendo = true;
    vibrando = error;
    inicioMovimiento = ahora;
    pasosIntegrados = 0;
    velocidad.set(0, 0);
    velocidadTamano.set(0, 0);
  }

  // El mismo muelle controla el desplazamiento y el cambio de tamaño.
  private void integrar(PVector valor, PVector meta, PVector v, float k, float c) {
    // Ley de Hooke. El muelle tira hacia la meta y la amortiguación frena el movimiento.
    PVector fuerzaElastica = PVector.sub(valor, meta).mult(-k);
    PVector fuerzaAmortiguacion = PVector.mult(v, -c);
    PVector fuerzaResultante = PVector.add(fuerzaElastica, fuerzaAmortiguacion);
    // Segunda ley de Newton. Dividimos la fuerza resultante por la masa.
    PVector aceleracion = PVector.div(fuerzaResultante, MASA);

    // Euler semiimplícito usa la nueva velocidad para actualizar la posición.
    v.add(PVector.mult(aceleracion, PASO));
    valor.add(PVector.mult(v, PASO));
  }

  // Calcula cuántos pasos de 1/120 s han pasado desde el inicio del movimiento.
  // Solo ejecuta los que faltan, aunque se hayan dibujado pocos fotogramas.
  void actualizarMovimiento(int ahora) {
    if (!moviendo) return;
    int transcurrido = ahora - inicioMovimiento;
    int pasos = min(transcurrido, LIMITE_MS) * PASOS_POR_SEGUNDO / 1000;
    while (pasosIntegrados < pasos) {
      integrar(posicion, objetivo, velocidad, vibrando ? K_ERROR : K_MUELLE, amortiguacion);
      // El producto escalar se vuelve positivo al sobrepasar el destino.
      // El primer cruce dispara el sonido de rebote una sola vez.
      if (rebotePendiente && (posicion.x - objetivo.x) * (objetivo.x - origen.x)
          + (posicion.y - objetivo.y) * (objetivo.y - origen.y) > 0) {
        rebotePendiente = false;
        sonido.reproducir(Efecto.REBOTE);
      }
      if (!vibrando) integrar(tamano, tamanoObjetivo, velocidadTamano, K_MUELLE, C_TAMANO);
      pasosIntegrados++;
    }

    // Pasar por el objetivo con velocidad alta no basta para detenerse.
    boolean estable = posicion.dist(objetivo) <= TOL_POS && velocidad.mag() <= TOL_VEL
      && tamano.dist(tamanoObjetivo) <= TOL_POS && velocidadTamano.mag() <= TOL_VEL;
    if (estable || transcurrido >= LIMITE_MS) {
      posicion.set(objetivo);
      tamano.set(tamanoObjetivo);
      velocidad.set(0, 0);
      velocidadTamano.set(0, 0);
      moviendo = false;
      vibrando = false;
    }
  }

  boolean movimientoFinalizado() {
    return !moviendo;
  }

  // Compartir el instante de inicio sincroniza las tarjetas de memorización.
  void iniciarVolteo(boolean mostrarFoto, int ahora) {
    if (girando || visible == mostrarFoto) return;
    inicioVolteo = ahora;
    destinoVisible = mostrarFoto;
    girando = true;
  }

  // A mitad del giro cambia la cara. El valor absoluto del coseno evita reflejarla.
  void actualizarVolteo(int ahora) {
    if (!girando) return;
    float progreso = constrain((ahora - inicioVolteo) / float(DURACION_VOLTEO_MS), 0, 1);
    if (progreso >= 0.5) visible = destinoVisible;
    escalaHorizontal = max(0.001, abs(cos(PI * progreso)));
    if (progreso >= 1) {
      escalaHorizontal = 1;
      girando = false;
    }
  }

  boolean volteoFinalizado() {
    return !girando;
  }

  // Escalar desde el centro mantiene la altura y las coordenadas originales.
  private void aplicarVolteo(float x, float y, float ancho, float alto) {
    if (!girando) return;
    float centroX = x + ancho / 2;
    float centroY = y + alto / 2;
    translate(centroX, centroY);
    scale(escalaHorizontal, 1);
    translate(-centroX, -centroY);
  }

  // El marco, la sombra y el contenido giran juntos.
  void dibujar() {
    pushMatrix();
    aplicarVolteo(x, y, ancho, alto);
    pushStyle();
    dibujarCara(x, y, ancho, alto, visible);
    popStyle();
    popMatrix();
  }

  // El marco se adapta al espacio de cada pantalla.
  private void dibujarMarco(float x, float y, float ancho, float alto) {
    rectMode(CORNER);
    noStroke();
    fill(0, 100);
    rect(x, y + 4, ancho, alto, 7);
    stroke(DORADO);
    strokeWeight(2);
    fill(MARRON);
    rect(x, y, ancho, alto, 7);
  }

  // Memorización y recuperación comparten el marco y el giro de ambas caras.
  private void dibujarCara(float x, float y, float ancho, float alto, boolean mostrarFoto) {
    dibujarMarco(x, y, ancho, alto);
    if (mostrarFoto) {
      dibujarCaraVisible(x, y, ancho, alto, alto == altoRec);
    } else {
      textFont(fuenteTitulo, min(72, alto * 0.46));
      textAlign(CENTER, CENTER);
      fill(CREMA);
      text(str(numero), x + ancho / 2, y + alto / 2);
    }
  }

  // Se excluyen los huecos y las esquinas exteriores al borde redondeado.
  boolean bajoCursorRecuperacion() {
    float dx = mouseX - constrain(mouseX, rx + 7, rx + anchoRec - 7);
    float dy = mouseY - constrain(mouseY, ry + 7, ry + altoRec - 7);
    return dx * dx + dy * dy <= 49;
  }

  // Solo un acierto reciente descubre la imagen. El verde permanece después.
  void dibujarRecuperacion(boolean recuperada, boolean elegida, boolean encima, boolean pulsada) {
    pushStyle();
    pushMatrix();
    // El centro físico permanece fijo durante la escala horizontal del giro.
    float izquierda = posicion.x - tamano.x / 2;
    float arriba = posicion.y - tamano.y / 2;
    aplicarVolteo(izquierda, arriba, tamano.x, tamano.y);
    boolean mostrarFoto = visible && recuperada && elegida;
    dibujarCara(izquierda, arriba, tamano.x, tamano.y, mostrarFoto);

    if (recuperada || elegida) {
      noFill();
      stroke(recuperada ? ACIERTO : ERROR);
      strokeWeight(4);
      rect(izquierda, arriba, tamano.x, tamano.y, 7);
    } else if (encima) {
      // La pulsación oscurece la tarjeta sin cambiar el área de clic.
      if (pulsada) fill(VERDE_OSCURO, 85);
      else fill(DORADO, 45);
      stroke(pulsada ? CREMA : PERGAMINO);
      strokeWeight(2);
      rect(izquierda, arriba, tamano.x, tamano.y, 7);
    }
    popMatrix();
    popStyle();
  }

  // Se aplica el mismo ajuste proporcional al dibujar y al emitir luces.
  private float escalaFoto(float anchoFoto, float altoFoto) {
    PImage foto = recuerdo.fotografia;
    return min(anchoFoto / foto.width, altoFoto / foto.height);
  }

  // El margen de 4 px mantiene el centro de cada luz dentro de la foto.
  PVector puntoEnFotografia() {
    PImage foto = recuerdo.fotografia;
    float altoFoto = tamano.y - RESERVA_PIE;
    float escala = escalaFoto(tamano.x - 2 * MARGEN_FOTO, altoFoto);
    float mitadX = foto.width * escala / 2 - 4;
    float mitadY = foto.height * escala / 2 - 4;
    float centroY = posicion.y - tamano.y / 2 + MARGEN_FOTO + altoFoto / 2;
    return new PVector(posicion.x + random(-mitadX, mitadX), centroY + random(-mitadY, mitadY));
  }

  // En el resultado se muestran todas las fotos sin cambiar el estado de las tarjetas.
  void dibujarResultado(boolean acierto) {
    float arriba = 294 + ((numero - 1) / 5) * 134;
    float altura = 122;
    pushStyle();
    dibujarMarco(rx, arriba, anchoRec, altura);
    dibujarCaraVisible(rx, arriba, anchoRec, altura, true);
    noFill();
    stroke(acierto ? ACIERTO : ERROR);
    strokeWeight(4);
    rect(rx, arriba, anchoRec, altura, 7);
    dibujarMarcaResultado(rx + 64, arriba + altura - 14, acierto);
    popStyle();
  }

  // El formato compacto reduce el espacio reservado al número y al año.
  private void dibujarCaraVisible(float x, float y, float ancho, float alto, boolean compacta) {
    // La menor escala permite ver la foto completa, incluso si es vertical.
    float anchoFoto = ancho - 2 * MARGEN_FOTO;
    float altoFoto = alto - (compacta ? RESERVA_PIE_COMPACTO : RESERVA_PIE);
    noStroke();
    fill(VERDE_OSCURO);
    rect(x + MARGEN_FOTO, y + MARGEN_FOTO, anchoFoto, altoFoto);
    PImage foto = recuerdo.fotografia;
    float escala = escalaFoto(anchoFoto, altoFoto);
    imageMode(CENTER);
    image(foto, x + ancho / 2, y + MARGEN_FOTO + altoFoto / 2, foto.width * escala, foto.height * escala);

    // El disco dorado distingue el número que hay que memorizar del año.
    float pie = y + alto - (compacta ? 14 : 21);
    ellipseMode(CENTER);
    fill(DORADO);
    float diametro = compacta ? 21 : 33;
    circle(x + 26, pie, diametro);
    textAlign(CENTER, CENTER);
    textFont(fuenteTitulo, compacta ? 15 : 22);
    fill(VERDE_OSCURO);
    text(str(numero), x + 26, pie);
    stroke(DORADO, 160);
    strokeWeight(1);
    if (!compacta) line(x + 53, pie, x + ancho - 90, pie);
    textFont(fuenteTitulo, compacta ? 16 : 21);
    fill(CREMA);
    text(str(recuerdo.anio), x + ancho - (compacta ? 37 : 48), pie);
  }
}
