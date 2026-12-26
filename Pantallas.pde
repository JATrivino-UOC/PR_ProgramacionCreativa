// Representación de la pantalla de inicio
void dibujarInicio() {
  background(VERDE_OSCURO);

  imageMode(CORNER);

  // Fondo de la pantalla
  image(fondoVerde, 0, 0, width, height);

  // Marco ornamental
  image(marcoPantalla, 0, 0, width, height);

  // Título y texto introductorio
  dibujarTituloInicio();

  // Fotografía inclinada en la mitad derecha del collage.
  personaje.dibujarRetrato(925, 350, 360, 4);
}


// Representación del título y texto introductorio
void dibujarTituloInicio() {
  pushStyle();

  textAlign(CENTER, CENTER);

  // Título del videojuego
  textFont(fuenteTitulo);
  textSize(60);
  fill(DORADO);

  text("Fragmentos", 390, 185);
  text("de Memoria", 390, 260);

  // Separador ornamental
  stroke(DORADO);
  strokeWeight(1.5);

  line(150, 320, 375, 320);
  line(405, 320, 630, 320);

  // Rombo central del separador
  noStroke();
  quad(390, 313, 397, 320, 390, 327, 383, 320);

  // Frase introductoria
  textFont(fuenteCursiva);
  textSize(30);
  fill(CREMA);

  text("Nuestros recuerdos nos hacen", 390, 365);
  text("quienes somos.", 390, 400);

  popStyle();
}

// Superpone el marco, el título y las fases al paisaje del camino.
void dibujarCamino(Hito[] hitos) {
  pushStyle();
  background(VERDE_OSCURO);
  imageMode(CORNER);
  image(fondoCamino, 0, 0, width, height);
  image(marcoPantalla, 0, 0, width, height);

  // La sombra separa las letras doradas del cielo y las montañas.
  String titulo = "El camino de la memoria";
  textAlign(CENTER, CENTER);
  textFont(fuenteTitulo, 48);
  fill(0, 210);
  text(titulo, width / 2 + 2, 128);
  fill(DORADO);
  text(titulo, width / 2, 125);

  for (Hito hito : hitos) {
    hito.dibujar();
  }
  popStyle();
}

// Fondo común de las instrucciones y la pantalla de memorización.
void dibujarFondoConTitulo(String titulo, float y) {
  pushStyle();
  imageMode(CORNER);
  image(fondoVerde, 0, 0, width, height);
  image(marcoPantalla, 0, 0, width, height);
  textAlign(CENTER, CENTER);
  textFont(fuenteTitulo, 48);
  fill(DORADO);
  text(titulo, width / 2, y);
  popStyle();
}

// Las capas translúcidas dejan entrever la textura y oscurecen los bordes.
void dibujarPergamino() {
  pushStyle();
  rectMode(CORNER);
  noStroke();
  fill(0, 100);
  rect(114, 125, 1060, 462, 9);
  fill(DORADO, 245);
  rect(110, 118, 1060, 462, 9);
  fill(PERGAMINO, 215);
  rect(114, 122, 1052, 454, 7);
  fill(CREMA, 85);
  rect(120, 128, 1040, 442, 4);

  // Filete interior y separador con el rombo de la pantalla de inicio.
  noFill();
  stroke(MARRON, 160);
  strokeWeight(1);
  rect(121, 129, 1038, 440, 4);
  line(242, 180, 628, 180);
  line(652, 180, 1038, 180);
  fill(MARRON);
  noStroke();
  quad(640, 175, 645, 180, 640, 185, 635, 180);
  popStyle();
}

// Desfase vertical de la tinta de los dígitos 1 a 7 en Cormorant Garamond Bold a 23 px.
final int[] ajusteCifras = {5, 5, 8, 7, 7, 2, 7};

// La segunda línea, si existe, mantiene la sangría de la primera.
void dibujarRegla(int numero, float y, String regla) {
  pushStyle();
  ellipseMode(CENTER);
  stroke(DORADO);
  strokeWeight(1.5);
  fill(MARRON);
  ellipse(165, y, 31, 31);
  textAlign(CENTER, CENTER);
  textFont(fuenteNegrita, 23);
  fill(CREMA);
  text(numero, 165, y - ajusteCifras[numero - 1]);

  textAlign(LEFT, CENTER);
  textFont(fuenteTexto, 25);
  fill(VERDE_OSCURO);
  String[] lineas = split(regla, '\n');
  for (int i = 0; i < lineas.length; i++) {
    text(lineas[i], 198, y + i * 26);
  }
  popStyle();
}

// Los saltos separan las ideas largas sin reducir el tamaño de la letra.
void dibujarInstrucciones() {
  dibujarFondoConTitulo("Ayúdame a recordar", 76);
  dibujarPergamino();
  pushStyle();
  textAlign(CENTER, CENTER);
  textFont(fuenteCursiva, 29);
  fill(MARRON);
  text("He perdido mis recuerdos. Necesito tu ayuda para recuperar mi identidad.", 640, 153);
  popStyle();

  dibujarRegla(1, 206, "Observa las diez fotografías durante un máximo de 40 segundos.");
  dibujarRegla(2, 247, "Memoriza la relación entre cada acontecimiento histórico y su número.");
  dibujarRegla(3, 288, "Una vez ocultas las fotografías, lee mis recuerdos personales e identifica\nel acontecimiento correspondiente.");
  dibujarRegla(4, 353, "Selecciona la tarjeta numerada que creas correcta. Dispondrás de 30 segundos\ny un único intento por recuerdo.");
  dibujarRegla(5, 418, "Puedes solicitar una pista adicional una sola vez durante toda la partida.\nAl hacerlo, dispondrás de 15 segundos adicionales.");
  dibujarRegla(6, 483, "Cada acierto permitirá recuperar un fragmento de mi memoria y devolverá\nprogresivamente la nitidez a mi rostro.");
  dibujarRegla(7, 548, "El recorrido consta de cinco fases con dos recuerdos en cada una.");
}

// La cuadrícula se mantiene en ambas pantallas.
void dibujarMemorizacion(Tarjeta[] tarjetas) {
  dibujarFondoConTitulo("Fragmentos del pasado", 83);
  pushStyle();
  textAlign(CENTER, CENTER);
  textFont(fuenteCursiva, 29);
  fill(CREMA);
  if (tarjetas.length == 0) {
    text("No se pudieron cargar los recuerdos. Consulta la consola de Processing.", width / 2, height / 2);
  } else {
    text("Memoriza cada fotografía y su número", width / 2, 126);
    for (Tarjeta tarjeta : tarjetas) {
      tarjeta.dibujar();
    }
  }
  popStyle();
}

// La barra se vacía de forma continua. El texto redondea hacia arriba.
void dibujarTiempoMemoria(int restante, int duracion) {
  pushStyle();
  float aviso = constrain(1 - restante / 10000.0, 0, 1);
  color tono = lerpColor(DORADO, ERROR, aviso);
  textFont(fuenteTitulo, 28);
  textAlign(CENTER, CENTER);
  fill(lerpColor(CREMA, ERROR, aviso));
  text(ceil(restante / 1000.0) + " s", 122, 625);

  rectMode(CORNER);
  stroke(DORADO);
  strokeWeight(1);
  fill(VERDE_OSCURO);
  rect(184, 616, 656, 18, 9);
  noStroke();
  fill(tono);
  rect(187, 619, 650.0 * restante / duracion, 12, 6);
  popStyle();
}

// Vista provisional con las mismas tarjetas, ahora ocultas.
void dibujarRecuperacion(Tarjeta[] tarjetas) {
  dibujarFondoConTitulo("Recupera mis recuerdos", 83);
  for (Tarjeta tarjeta : tarjetas) tarjeta.dibujar();
}