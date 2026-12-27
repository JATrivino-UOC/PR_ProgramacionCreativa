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

// Los dos relojes comparten el aviso sin cambiar el rojo de las tarjetas.
color colorDelTiempo(int restante) {
  if (restante >= 10000) return DORADO;
  if (restante >= 5000) return lerpColor(DORADO, #E77B48, (10000 - restante) / 5000.0);
  return lerpColor(#E77B48, #F04444, 1 - restante / 5000.0);
}

// La barra se vacía de forma continua. El texto redondea hacia arriba.
void dibujarTiempoMemoria(int restante, int duracion) {
  pushStyle();
  color tono = colorDelTiempo(restante);
  textFont(fuenteTitulo, 28);
  textAlign(CENTER, CENTER);
  fill(tono);
  text(ceil(restante / 1000.0) + " s", 122, 625);

  rectMode(CORNER);
  stroke(tono);
  strokeWeight(1);
  fill(VERDE_OSCURO);
  rect(184, 616, 656, 18, 9);
  noStroke();
  fill(tono);
  rect(187, 619, 650.0 * restante / duracion, 12, 6);
  popStyle();
}

// La fase indica el avance del recorrido, independiente de la memoria recuperada.
void dibujarRecuperacion(String indicador, String relato, String pista, boolean agotado, float porcentaje) {
  dibujarFondoConTitulo("Recupera mis recuerdos", 82);
  pushStyle();
  textAlign(CENTER, CENTER);
  textFont(fuenteNegrita, 27);
  fill(CREMA);
  text(indicador, width / 2, 127);

  dibujarMemoriaPersonal(porcentaje);
  if (agotado) {
    dibujarRelato("Se ha acabado el tiempo. No he conseguido recordar este momento.", "");
  } else {
    dibujarRelato(relato, pista);
  }
  popStyle();
}

// El mismo degradado de la memorización avisa durante los últimos diez segundos.
void dibujarTiempoRecuperacion(int restante, int total) {
  pushStyle();
  color tono = colorDelTiempo(restante);
  textAlign(CENTER, CENTER);
  textFont(fuenteTitulo, 27);
  fill(tono);
  text(ceil(restante / 1000.0) + " s", 490, 625);
  dibujarBarraRecuperacion(546, 617, 362, restante / float(total), tono, tono);
  popStyle();
}

// El texto y el relleno se calculan con el mismo porcentaje de la partida.
void dibujarMemoriaPersonal(float porcentaje) {
  personaje.dibujarRetrato(250, 334, 276, 4);
  textFont(fuenteNegrita, 30);
  fill(CREMA);
  text("Memoria recuperada", 250, 536);
  textFont(fuenteTitulo, 39);
  fill(DORADO);
  text(round(porcentaje) + " %", 250, 584);
  dibujarBarraRecuperacion(100, 617, 300, porcentaje / 100.0, DORADO, ACIERTO);
}

// La memoria conserva el borde dorado. El reloj colorea borde y relleno a la vez.
void dibujarBarraRecuperacion(float x, float y, float ancho, float fraccion, color borde, color relleno) {
  rectMode(CORNER);
  stroke(borde);
  strokeWeight(1);
  fill(VERDE_OSCURO);
  rect(x, y, ancho, 16, 8);
  if (fraccion > 0) {
    noStroke();
    fill(relleno);
    rect(x + 3, y + 3, (ancho - 6) * fraccion, 10, 5);
  }
}

// El pergamino final es más bajo para dejar espacio a las fotografías.
void dibujarPanelNarrativo(float alto) {
  rectMode(CORNER);
  noStroke();
  fill(0, 100);
  rect(454, 164, 748, alto, 8);
  fill(DORADO);
  rect(450, 158, 748, alto, 8);
  fill(PERGAMINO);
  rect(454, 162, 740, alto - 8, 6);
  stroke(MARRON, 150);
  strokeWeight(1);
  fill(CREMA, 75);
  rect(460, 168, 728, alto - 20, 4);
}

// El relato y la pista mantienen su panel de 184 píxeles.
void dibujarRelato(String relato, String pista) {
  pushStyle();
  dibujarPanelNarrativo(184);
  // Solo se compacta el texto cuando el turno incluye una pista.
  boolean conPista = !pista.isEmpty();
  textFont(fuenteNegrita, conPista ? 25 : 28);
  fill(MARRON);
  text("Un fragmento de mi pasado...", 824, conPista ? 183 : 190);
  float separador = conPista ? 199 : 210;
  line(606, separador, 1042, separador);

  // Ajusta las líneas a la anchura real de la cursiva sin cortar palabras.
  textFont(fuenteCursiva, conPista ? 23 : 25);
  fill(VERDE_OSCURO);
  String linea = "";
  int y = conPista ? 214 : 232;
  for (String palabra : split(relato, ' ')) {
    String candidata = linea.isEmpty() ? palabra : linea + " " + palabra;
    if (textWidth(candidata) > 684) {
      text(linea, 824, y);
      y += conPista ? 23 : 27;
      linea = palabra;
    } else {
      linea = candidata;
    }
  }
  text(linea, 824, y);

  // La pista conserva su propio encabezado y el relato sigue visible.
  if (conPista) {
    fill(MARRON);
    textFont(fuenteNegrita, 22);
    text("Pista adicional", 824, 285);
    textFont(fuenteTexto, 22);
    if (textWidth(pista) > 684) textSize(22 * 684 / textWidth(pista));
    fill(VERDE_OSCURO);
    text(pista, 824, 310);
  }
  popStyle();
}

// La reflexión depende exclusivamente del porcentaje final de la partida.
// Los saltos separan las dos líneas de cada mensaje dentro del pergamino.
String reflexionFinal(int porcentaje) {
  if (porcentaje == 0) {
    return "Todavía no consigo recordar mi pasado,\npero este puede ser el comienzo de un nuevo camino.";
  }
  if (porcentaje <= 40) {
    return "Algunos recuerdos empiezan a regresar. Todavía quedan\nmuchos fragmentos de mi historia por descubrir.";
  }
  if (porcentaje <= 70) {
    return "Poco a poco, las piezas de mi pasado empiezan a encajar.\nAhora siento que estoy recuperando una parte de mí.";
  }
  if (porcentaje <= 90) {
    return "Casi todos mis recuerdos han regresado. Estoy muy cerca\nde reconstruir la historia de quien fui.";
  }
  // Solo la recuperación completa permite recordar el nombre.
  return "Ahora lo recuerdo todo. Me llamo Daniel. Los recuerdos\nvuelven a formar parte de mí y puedo mirar hacia el futuro.";
}

// La forma distingue ambos resultados incluso sin percibir los colores.
void dibujarMarcaResultado(float x, float y, boolean acierto) {
  pushStyle();
  ellipseMode(CENTER);
  noStroke();
  fill(acierto ? ACIERTO : ERROR);
  circle(x, y, 18);
  strokeWeight(2);
  if (acierto) {
    stroke(VERDE_OSCURO);
    line(x - 5, y, x - 1, y + 4);
    line(x - 1, y + 4, x + 5, y - 4);
  } else {
    stroke(CREMA);
    line(x - 4, y, x + 4, y);
  }
  popStyle();
}

// El retrato conserva la nitidez alcanzada al finalizar el último turno.
void dibujarResultado(int porcentaje) {
  dibujarFondoConTitulo("Fragmentos recuperados", 82);
  pushStyle();
  textAlign(CENTER, CENTER);
  textFont(fuenteCursiva, 29);
  fill(CREMA);
  text("Un nuevo comienzo", 640, 127);
  dibujarMemoriaPersonal(porcentaje);

  dibujarPanelNarrativo(120);
  textFont(fuenteNegrita, 27);
  fill(MARRON);
  text("Mis recuerdos...", 824, 184);
  line(606, 201, 1042, 201);
  textFont(fuenteCursiva, 24);
  textLeading(27);
  fill(VERDE_OSCURO);
  text(reflexionFinal(porcentaje), 824, 234);

  // La leyenda comparte los símbolos del pie de las tarjetas.
  dibujarMarcaResultado(568, 578, true);
  dibujarMarcaResultado(832, 578, false);
  textAlign(LEFT, CENTER);
  textFont(fuenteNegrita, 22);
  fill(CREMA);
  text("Recuerdo recuperado", 586, 578);
  text("Recuerdo no recuperado", 850, 578);
  popStyle();
}
