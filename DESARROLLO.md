# Estado de desarrollo — Fragmentos de Memoria

Fecha de traspaso: 23 de diciembre de 2026.
Estado basado en la conversación con el estudiante; no se ha inspeccionado el proyecto local desde ChatGPT. Codex debe contrastarlo con los archivos reales antes de modificar nada.

## Bloque 1. Preparación
- [x] Concepto, reglas, pantallas y resolución definidos.
- [x] Diez acontecimientos, recuerdos y ayudas aprobados.
- [x] Proyecto `FragmentosDeMemoria` creado en Processing, modo Java.
- [x] Carpetas `data/fondos`, `interfaz`, `personaje`, `acontecimientos`, `fuentes`, `sonidos`, `datos` creadas según confirmación del usuario.
- [x] Preparación de fondo, marco, retrato y fuentes indicada al usuario; comprobar existencia y nombres reales.
- [x] Pestañas `Configuracion.pde`, `Juego.pde`, `Pantallas.pde` creadas.

## Bloque 2. Pantalla de inicio
- [x] Paso 1: ventana 1280 × 720, título de ventana, 60 FPS y fondo verde. Confirmado por el usuario.
- [x] Paso 2: marco ornamental PNG superpuesto. Confirmado por el usuario.
- [x] Paso 3: tipografías, título y frase incorporados. El estudiante confirmó la comprobación visual en Processing.
- [x] Paso 4: retrato, marco, difuminado y composición verificados por el estudiante en Processing.
- [ ] Paso 5: botón «Comenzar» y transición a CAMINO implementados. Pendiente de comprobación visual e interacción.

### Referencia del paso 3
`Configuracion.pde`: PFont fuenteTitulo, fuenteTexto, fuenteCursiva, fuenteNegrita. En `cargarRecursos()`, cargar las fuentes previstas en ESPECIFICACIONES.md con `createFont` (título 64, textos 28). Conservar carga del fondo y marco.
`Pantallas.pde`: `dibujarInicio()` dibuja fondo y marco y llama a `dibujarTituloInicio()`. Esta última usa `pushStyle()`/`popStyle()`, alineación CENTER,CENTER, Cinzel Bold tamaño 60, dorado, título en dos líneas centradas en (390,185) y (390,260). Separador dorado a y=320, segmentos x=150–375 y 405–630 con rombo central en x=390. Frase en cursiva crema tamaño 30, líneas centradas en (390,365) y (390,400): «Nuestros recuerdos nos hacen» / «quienes somos.» Dejar espacio derecho para retrato. Adaptar solo si es necesario tras comprobar los recursos y con aprobación del usuario.

## Bloque 3. Camino de la memoria
- [x] Fondo definitivo aportado por el estudiante en `data/fondos/camino_memoria.png` (1672 × 941).
- [x] Paso 2 verificado por el estudiante tras ajustar los cinco centros del sendero. Se mantienen los radios de 30 píxeles.
- [x] Paso 3 verificado por el estudiante en Processing. Funcionan la iluminación, la interacción y el acceso a INSTRUCCIONES.
- [x] Paso 4. Progresión completa entre las cinco fases verificada por el estudiante.

## Bloque 4. Instrucciones
- [x] El estudiante dio por finalizado y verificado el bloque 4, incluido el centrado de las cifras.
- «Comenzar a memorizar» abre MEMORIZACION. La cuenta de 40 segundos empieza al dibujar las fotografías.

## Bloque 5. Datos y fotografías
- [x] Paso 1. El estudiante confirmó la preparación de las diez imágenes de acontecimientos históricos.
- [x] Paso 2. Creado y validado `data/datos/recuerdos.csv` con diez registros y siete columnas.

- [x] Paso 3 completado por el estudiante, incluida la sustitución de la imagen de 2008.
- [x] Paso 4. El estudiante confirmó la composición de memorización, la distribución aleatoria y la ocultación de imágenes.

## Bloque 6. Recuperación
- [x] Paso 1. Composición, distribución, estética y legibilidad verificadas por el estudiante.
- [x] Paso 2. Presentación aleatoria verificada por el estudiante.
- [x] Paso 3. Selección de tarjetas y resultados verificados por el estudiante.
- [x] Paso 4 verificado por el estudiante, incluidas las correcciones de los relojes y la pista.
- [x] Paso 5 verificado por el estudiante. Bloque 6 completado.

## Bloque 7. Animaciones
- [x] Paso 1. Volteo verificado por el estudiante.
- [x] Paso 2. Desplazamiento, muelle amortiguado y vibración verificados por el estudiante.
- [x] Paso 3. Partículas luminosas verificadas por el estudiante.
- [x] Paso 4 verificado por el estudiante. Bloque 7 completado.

## Bloque 8. Resultado final
- [x] Paso 1. Composición de RESULTADO verificada por el estudiante.
- [x] Paso 2 verificado por el estudiante. Bloque 8 completado.

## Bloque 9. Sonido
- [x] Paso 1. Selección y preparación de los nueve MP3 completadas por el estudiante.
- [x] Paso 2. Música ambiental verificada por el estudiante.
- [x] Paso 3. Efectos y ajuste del botón al 5 % verificados por el estudiante.
- [ ] Paso 4. Controles independientes implementados. Pendiente de validación del estudiante en Processing.

## Bloque 10. Revisión final
- [x] Revisión visual de las seis pantallas realizada por el estudiante. Versión previa respaldada en GitHub con la etiqueta `v1.0-pre-revision-final`.
- [x] Paso 2. Revisión y ajustes visuales verificados por el estudiante.
- [x] Paso 3. Indicadores por fase y revelación del nombre verificados por el estudiante.
- [x] Paso 4. Validado por el estudiante. Juego fluido, animaciones y sonidos correctos. Se observó espera al pulsar Play.
- [x] Paso 5.1. Cambios descartados por decisión del estudiante. Restauración validada en Processing.
- [ ] Pasos 5.2 y 5.3 unificados. Limpieza, simplificación y organización del código pendientes de validación en Processing.

## Bloques posteriores (pendientes)
- Completar las transiciones entre las restantes pantallas.
- Documentación de la autoría, procedencia y licencias de las fotografías.
- Pruebas de flujo completo, tiempos agotados, ayuda, errores, aciertos, reinicio y límites de interacción.
- Revisión de clases, funciones, comentarios, fuentes, licencias y documentación de asistencia de IA.

## Cuestiones pendientes
- Verificar el botón y la transición a CAMINO en Processing.
- Confirmar interpretación académica del mínimo 60 % original respecto a IA. No darlo por resuelto.
- Preparar recursos para pantallas posteriores, con procedencia y licencias.
- Definir detalles visuales de las transiciones y nombre del personaje si se decide mostrarlo.

## Registro
Añadir entradas breves con tarea, archivos modificados, comprobaciones reales y siguiente paso. No marcar como verificado algo que el usuario aún no ha probado.

### Bloque 2, paso 4
- Con asistencia de IA (Codex) se creó Personaje.pde y se integró el retrato en Configuracion.pde y Pantallas.pde. La foto cuadrada de data/personaje/retrato.jpg conserva sus proporciones, con marco de pergamino y giro de 4 grados.
- Se corrigieron tres nombres en data/fondos/Urls_recursos.txt conservando los enlaces.
- La recuperación empieza al 0 %. Solo se filtra una copia cuando cambia el nivel de difuminado. Al 100 % se muestra el original. La conexión con los aciertos queda para la mecánica de recuperación.
- Revisados el código y las rutas. El estudiante confirmó la validación visual.

### Bloque 2, paso 5
- Con asistencia de IA (Codex) se creó Boton.pde con estados normal, bajo el cursor, pulsado y deshabilitado. «Comenzar» se centra en (390, 495) y mide 270 × 64 píxeles.
- Juego.pde define los seis estados y gestiona el paso de INICIO a CAMINO. FragmentosDeMemoria.pde delega el dibujo y los eventos del ratón. Pantallas.pde incorpora el camino provisional.
- Compilación correcta con processing-java --build. Pendiente de comprobar en Processing el aspecto, el cursor, la cancelación al soltar fuera y la transición única al soltar dentro.
- Tras la validación del estudiante, el siguiente bloque abordará el paisaje y los cinco hitos.

### Bloque 3, paso 2
- Con asistencia de IA (Codex) se creó Hito.pde y se actualizaron Configuracion.pde, Juego.pde y Pantallas.pde. El camino sustituyó la vista provisional. ESPECIFICACIONES.md recoge las posiciones y los tres estados definitivos de los hitos.
- Compilación correcta mediante processing-java --build. El estudiante validó la composición y el centrado de los hitos.

### Bloque 3, paso 3
- Con asistencia de IA (Codex) se actualizaron Hito.pde, Juego.pde y Pantallas.pde. El halo dorado oscila cada tres segundos. El hito activo se ilumina bajo el cursor y se oscurece al pulsar.
- El primer hito abre INSTRUCCIONES al pulsar y soltar dentro del disco con el botón izquierdo. La vista provisional contiene fondo verde, marco y título. Quedan pendientes el contenido y la progresión entre fases.
- Compilación correcta con processing-java --build. El estudiante confirmó la comprobación visual y funcional del paso 3.

### Bloque 3, paso 4 · 24 de diciembre de 2026
- Con asistencia de IA (Codex) se actualizó Juego.pde para controlar cinco fases de dos recuerdos. Solo el primer hito abre las instrucciones. Los siguientes entran directamente en RECUPERACION.
- La futura mecánica debe llamar a registrarRecuerdoResuelto() una sola vez al terminar cada turno, también si hubo error o se agotó el tiempo. El primer turno mantiene la fase. El segundo actualiza los hitos y vuelve al camino, salvo en la quinta fase, que conduce a RESULTADO.
- reiniciarProgreso() restablece los contadores e hitos y se usa al comenzar. La pantalla de destino se elige por separado.
- Compilación correcta con processing-java --build. En una copia temporal se simuló la entrada inicial a RECUPERACION y se registraron diez turnos. Se comprobaron los estados de los hitos, los clics válidos, inactivos y cancelados, el acceso directo en las fases 2 a 5, el resultado y el reinicio.
- En la interfaz se puede verificar el recorrido hasta INSTRUCCIONES. Quedan pendientes la conexión con los turnos reales y la comprobación visual de la partida completa. No se añadieron controles de prueba al proyecto.

### Bloque 4 · 24 de diciembre de 2026
- Con asistencia de IA (Codex) se modificaron Pantallas.pde y Juego.pde. «Ayúdame a recordar» incluye la introducción y siete reglas en un pergamino dibujado en Processing. Se reutiliza Boton para acceder a «Fragmentos del pasado».
- Compilación correcta con processing-java --build. Una prueba temporal sin ventana con las fuentes del proyecto midió las once líneas de reglas (máximo 749 px redondeado hacia arriba) y comprobó los clics cancelados, el cursor y la transición a MEMORIZACION.
- El estudiante validó la pantalla y solicitó ajustar la numeración. Sin temporizador, fotos ni tarjetas.
- Con asistencia de IA (Codex) se ajustó en Pantallas.pde la altura de cada cifra según sus límites visibles en Cormorant Garamond Bold a 23 px. Se conservaron los círculos y el resto de la pantalla. Compilación correcta con processing-java --build. Ajuste verificado por el estudiante.

### Bloque 5, pasos 1 y 2 · 24 de diciembre de 2026
- El estudiante preparó las fotografías y facilitó los datos. Con asistencia de IA (Codex) se creó el CSV y se actualizó ESPECIFICACIONES.md. La proclamación de Felipe VI en 2014 sustituye definitivamente al tsunami de Japón en el registro 6.
- Se comprobó la lectura en UTF-8, la cabecera, los diez identificadores y los siete campos por fila. Los nombres y extensiones coinciden exactamente con los diez archivos de data/acontecimientos/. No se modificaron las fotografías ni las pestañas de Processing.
- Carga comprobada en el paso 3.

### Bloque 5, paso 3 · 26 de diciembre de 2026
- Con asistencia de IA (Codex) se crearon Recuerdo.pde y Tarjeta.pde y se actualizaron Juego.pde y Pantallas.pde. Al construir Juego en setup se cargan la tabla con cabecera y las diez imágenes una sola vez. Los errores se detallan en consola.
- Orden provisional del CSV. El número de cada posición es independiente del ID. Tarjetas de 216 × 200 px, separación de 13 px. Esquinas superiores izquierdas en x = 74, 303, 532, 761 y 990, con y = 161 y 374. Fotos completas en un área de 202 × 152 px.
- Compilación correcta con processing-java --build. Una prueba temporal de Processing sin ventana accedió a MEMORIZACION mediante clics simulados y verificó las diez imágenes, sus proporciones, números y años. Pendiente de revisión en la ventana del estudiante, especialmente el encuadre y los márgenes.
- Se reserva la zona inferior para futuros controles. Sin aleatorización, temporizador, interacción, ocultación, volteo ni paso desde MEMORIZACION a RECUPERACION.

### Bloque 5, paso 3 · Sustitución de la imagen de 2008 · 26 de diciembre de 2026
- El registro 3 (Crisis financiera, 2008) utiliza `data/acontecimientos/03_crisis_financiera.png`. Es una composición visual generada mediante IA con ChatGPT y no constituye una fotografía histórica original.
- Con asistencia de Codex se actualizó únicamente el nombre de la imagen en el CSV y se registró su procedencia en ESPECIFICACIONES.md. Compilación correcta con processing-java --build. La prueba de renderizado en memoria verificó la carga de las diez imágenes, sus proporciones, los números y los años.

### Bloque 5, paso 4 · 26 de diciembre de 2026
- Con asistencia de IA (Codex) se creó Temporizador.pde y se actualizaron Juego.pde, Tarjeta.pde y Pantallas.pde. Al comenzar se mezcla una copia de los recuerdos mediante Fisher-Yates. Los números y las posiciones permanecen fijos durante toda la partida.
- El reloj usa millis() y arranca al dibujar las fotografías. La barra y los segundos cambian gradualmente a rojo durante los últimos diez segundos. El botón y el vencimiento comparten una única salida que detiene el reloj y oculta las tarjetas. RECUPERACION muestra provisionalmente el título y los números.
- Compilación correcta mediante processing-java --build. Una prueba temporal sin ventana produjo 100 repartos distintos con los diez ID sin repeticiones y conservó el orden de los datos. Se revisaron las dos vistas renderizadas.
- Con millis() simulado se comprobaron la pausa, reanudación, ampliación y reinicio, la salida anticipada y el límite de 39 999 a 40 000 ms, también al mantener pulsado el botón. En los tres recorridos se conservó el tablero al simular el avance a la segunda fase.
- Pendiente de validación por el estudiante con el reloj real. Sin selección de tarjetas, preguntas, ayudas ni animaciones de recuperación.

### Bloque 6, paso 1 · 26 de diciembre de 2026
- Con asistencia de IA (Codex) se modificaron Juego.pde, Pantallas.pde y Tarjeta.pde. La fase y el turno proceden del progreso. Se muestra provisionalmente el sexto registro del CSV, el más largo. El retrato conserva su marco. La memoria al 0 %, el tiempo de 30 s y la pista deshabilitada son elementos visuales.
- Los mismos objetos Tarjeta conservan sus asociaciones. El reverso se dibuja a 140 × 103 px en recuperación y la cuadrícula de memorización conserva sus tarjetas de 216 × 200 px.
- Compilación correcta con processing-java --build. En una prueba temporal de Processing sin ventana se revisó la composición y se comprobó que los diez textos caben en tres líneas como máximo. Se verificaron la geometría original, la identidad del tablero y los números del 1 al 10 sin imágenes de acontecimientos. Tras clics en la pista y una tarjeta y 45 segundos simulados, el estado siguió en RECUPERACION.
- Pendiente de validar la composición en la ventana del estudiante. No se ha implementado la mecánica de recuperación.

### Botones de instrucciones y memorización · 26 de diciembre de 2026
- Con asistencia de Codex se actualizaron Juego.pde y ESPECIFICACIONES.md. «Comenzar a memorizar» mide 400 × 58 px y mantiene su centro en (640, 628). «Estoy preparado» sigue finalizando la observación. Compilación correcta con processing-java y comprobación de los dos rótulos mediante clics simulados.

### Bloque 6, paso 2 · 26 de diciembre de 2026
- Con asistencia de IA (Codex) se actualizó Juego.pde. Al comenzar, Fisher-Yates mezcla por separado dos copias de los datos, una para las tarjetas y otra para los relatos. obtenerRecuerdoActual() consulta la fase y los turnos resueltos. La versión definitiva compara los identificadores permanentes al confirmar la respuesta.
- Compilación correcta con processing-java --build. En 100 partidas simuladas se observaron 100 secuencias distintas y los diez posibles recuerdos iniciales. Los 1000 turnos tuvieron una única tarjeta correcta. Se conservaron las asociaciones y el orden del CSV, con dos turnos por fase y sin repeticiones ni omisiones. Se comprobaron los textos e indicadores de los diez turnos de una partida en memoria.
- La prueba temporal simuló la resolución de cada turno sin añadir controles. En la interfaz solo puede comprobarse el primer recuerdo de cada partida hasta implementar la interacción.

### Bloque 6, paso 3 · 26 de diciembre de 2026
- Con asistencia de IA (Codex) se modificaron Juego.pde, Tarjeta.pde y Pantallas.pde. La selección exige pulsar y soltar en la misma tarjeta disponible. Se registra el resultado por ID del recuerdo preguntado y se cuentan los aciertos. Ambos se reinician al comenzar.
- Durante 1500 ms se bloquea la interacción. El acierto revela la foto en verde y deja el número bloqueado en verde. El error solo muestra el borde rojo y la tarjeta vuelve a estar disponible. Al terminar el aviso se avanza una vez. RESULTADO muestra provisionalmente «Fragmentos recuperados».
- Compilación correcta con processing-java --build. Tres partidas temporales sin ventana con ratón y reloj simulados terminaron en RESULTADO con 10, 0 y 5 aciertos. Se comprobaron cancelación, clics repetidos, bloqueo, reutilización, límites de 1499 y 1500 ms, reinicio, dos turnos por fase y estados de los cinco hitos. Se revisaron las dos respuestas renderizadas.
- Pendiente de comprobar en la ventana real. El porcentaje, el retrato, la pista y el reloj de recuperación permanecen estáticos. El bloque 7 sustituirá el aviso provisional por animaciones.

### Bloque 6, paso 4 · 26 de diciembre de 2026
- Con asistencia de IA (Codex) se actualizaron Juego.pde y Pantallas.pde. Temporizador se reutiliza para contar 30 segundos por recuerdo. El reloj comienza al mostrar el relato, se detiene al confirmar la selección y no corre en CAMINO.
- La pista del CSV aparece bajo el relato y suma 15 segundos una vez por partida. La barra del turno con pista se calcula sobre 45 segundos. El agotamiento registra NO_RECUPERADO, bloquea los controles y muestra un mensaje durante 1,5 segundos antes de avanzar.
- Compilación correcta mediante processing-java --build. En dos partidas con reloj y ratón simulados se probaron aciertos, errores, vencimientos, clics en el límite, pausa durante los avisos y en CAMINO, uso único de la pista y reinicio. Ambas llegaron a RESULTADO, una con cuatro aciertos y otra con diez vencimientos.
- Pendiente de comprobar el reloj real, la pista y el mensaje de tiempo agotado en Processing.

### Bloque 6, paso 4 · Correcciones de temporizadores y pista
- Con asistencia de IA (Codex) se actualizaron Pantallas.pde, Juego.pde y Boton.pde. Barras, contornos y cifras comparten la transición de #C4A36A a #E77B48 y #F04444 en los segundos 10, 5 y 0. La paleta general y ERROR se mantienen.
- El botón cambia a «Pista utilizada» hasta la siguiente partida. El pergamino conserva el recuerdo y añade «Pista adicional» solo durante ese turno. Se mantienen los 15 segundos extra, la barra sobre 45 segundos, los aciertos sin penalización y el aviso narrativo de 1500 ms al vencer el plazo.
- Compilación correcta con processing-java --build. En pruebas temporales de Processing se comprobaron los colores, los diez pares de textos y tres partidas con 4, 0 y 3 aciertos. Se probaron el reinicio, la pista en fases 1 y 3, los clics al vencer el plazo y la transición única tras el aviso.
- Correcciones verificadas por el estudiante.

### Bloque 6, paso 5 · 26 de diciembre de 2026
- Con asistencia de IA (Codex) se modificaron Juego.pde y Pantallas.pde. porcentajeMemoria() devuelve aciertos × 10 entre 0 y 100, también en RESULTADO. El texto y el relleno ACIERTO se derivan de ese valor. Se conserva el borde dorado.
- Al acertar y al reiniciar se llama a Personaje.actualizarRecuperacion(). La clase existente calcula el nivel entre 38 y 0 a partir del original y evita repetir el filtro. La actualización es inmediata. El aviso conserva sus 1500 ms.
- Compilación correcta mediante processing-java --build. Tres partidas con clics y reloj simulados terminaron con 0, 5 y 10 aciertos. Se comprobaron los incrementos de 10 puntos, los píxeles de la barra, los once niveles distintos, los errores, los vencimientos, la pista, los clics repetidos y los cambios de fase. Al 100 % se usa el original intacto.
- Tras reiniciar el progreso y simular el regreso a INICIO, el retrato coincidió con la vista inicial en las tres pruebas. Sigue pendiente la interfaz definitiva de RESULTADO. No se añadieron controles de prueba al proyecto.

### Bloque 7, paso 1 · 26 de diciembre de 2026
- Con asistencia de IA (Codex) se modificaron Tarjeta.pde y Juego.pde. Cada giro dura 800 ms según millis(). Se escala en horizontal alrededor del centro con el valor absoluto del coseno y un mínimo de 0,001. La cara cambia a los 400 ms.
- Al finalizar la observación, las diez tarjetas comparten el instante de inicio. El reloj de recuperación arranca al presentar el primer relato tras el cierre. En un acierto se actualiza la memoria de inmediato, se revela la foto, se mantiene visible 1500 ms y se oculta antes de avanzar. Los errores conservan el aviso rojo sin giro.
- Compilación correcta con processing-java --build. En pruebas temporales de Processing sin ventana se completaron las cinco fases con 10, 0 y 5 aciertos. Se probaron ambas salidas de memorización, centro y altura constantes, caras a 399 y 400 ms, escala a 800 ms, bloqueo de pista y clics, relojes detenidos, borde verde y avance único.
- Volteo validado por el estudiante en Processing.

### Bloque 7, paso 2 · 27 de diciembre de 2026
- Con asistencia de IA (Codex) se modificaron Tarjeta.pde y Juego.pde. La tarjeta acertada se dibuja una sola vez en primer plano. Viaja al centro (640, 360), crece de 140 × 103 a 320 × 240 px y gira. Tras estabilizarse y completar el giro se muestra durante 1500 ms. El regreso físico y el cierre terminan antes de avanzar. Memoria y retrato siguen actualizándose al acertar.
- Modelo vectorial en píxeles y segundos. Para posición y dimensiones se calculan F_elástica = −k (p − objetivo), F_amortiguación = −c v y a = (F_elástica + F_amortiguación) / m. Euler semiimplícito actualiza v = v + a Δt y después p = p + v Δt con la nueva velocidad. Se toman pasos completos de 1/120 s según los milisegundos acumulados.
- Parámetros agrupados en Tarjeta.pde. Masa 1, k = 144, c = 10,5 en la ida y 16,5 en el regreso para limitar el sobrepaso en los bordes. Para el tamaño se usa k = 144 y c = 24 (amortiguación crítica). El error aplica una velocidad inicial horizontal de 270 px/s, k = 2500 y c = 16, sin giro. El aviso rojo dura 1500 ms.
- Al estar posición y tamaño a 0,25 px o menos del objetivo y sus velocidades a 2,5 px/s o menos, se fijan los valores exactos y se anulan las velocidades. Límite de seguridad de 2500 ms por trayecto. Cada partida crea tarjetas nuevas en reposo.
- Compilación correcta con processing-java --build. Pruebas temporales con las diez casillas a 30, 60 y 120 FPS simulados. Se contrastaron los pasos de integración, oscilaciones decrecientes, límites de ventana, estabilidad y retorno exacto. Vibración máxima observada de 3,9 px. Tres partidas con 10, 0 y 5 aciertos llegaron a RESULTADO. Se comprobaron los relojes, bloqueos, marcos, giros, imágenes y progresión.
- Pendiente de valorar la fluidez real, el sobrepaso y la vibración en Processing antes de avanzar al paso 3.

### Bloque 7, paso 3 · 27 de diciembre de 2026
- Con asistencia de IA (Codex) se creó Particula.pde y se actualizaron Juego.pde y Tarjeta.pde. Una vez estabilizada y abierta la tarjeta acertada, se programa una única emisión de 45 luces separadas por 10 ms (440 ms entre la primera y la última). Nacen dentro de la foto ajustada, con 4 px de margen, y convergen hacia (250, 334) con variación de ±12 px por eje.
- Posición, velocidad, aceleración y objetivo son vectores. Con masa unidad se aplica una atracción de 2200 px/s² en la dirección actual del destino y un rozamiento proporcional a la velocidad de 2,2 s⁻¹. Velocidad inicial en X de −95 a 35 px/s y en Y de −115 a 115 px/s, con límite de 690 px/s. Euler semiimplícito con pasos de 1/120 s según millis().
- Núcleos de 2 a 6 px en dorado, amarillo #FFE08A y crema. Opacidad máxima de 165 a 230 sobre 255. Dos halos de 4 y 2,3 veces el diámetro al 8 % y 21 % de opacidad relativa. Entrada de 90 ms, atenuación en los últimos 95 px antes del radio de llegada de 14 px o en los últimos 180 ms de vida.
- Vida máxima individual de 1350 ms desde la emisión. La tarjeta espera al menos 1500 ms y hasta que se vacíe la colección, con límite de seguridad de 1900 ms. Se retiran las luces en orden inverso y se limpia la colección al reiniciar. El retrato y el porcentaje aún cambian al acertar.
- Compilación correcta con processing-java --build. Tres partidas con reloj y ratón simulados llegaron a RESULTADO con 10, 0 y 5 aciertos. Las 675 partículas llegaron atenuadas al destino. Se comprobaron los orígenes, tiempos, bloqueo de interacción, retorno de las tarjetas, progresión, ausencia de emisión al fallar, usar pista o agotar el tiempo y limpieza al reiniciar durante una emisión.
- El estudiante verificó el sistema de partículas.

### Bloque 7, paso 4 · 27 de diciembre de 2026
- Con asistencia de IA (Codex) se modificaron Juego.pde, Personaje.pde y Pantallas.pde. El acierto se registra al confirmar. El porcentaje real sigue derivándose de aciertos × 10. Se prepara la siguiente imagen una vez por acierto y se mantiene oculta durante la ida, el giro y la emisión.
- Al vaciarse la colección de partículas, también por seguridad, comienza RECUPERANDO_MEMORIA. Durante 700 ms se aplica u = t²(3 − 2t) al porcentaje visual, el relleno y el fundido. La cifra se redondea. El halo detrás del marco usa 4u(1 − u). Al finalizar se fija el valor exacto, se libera la referencia temporal y al 100 % se usa la imagen original.
- El regreso exige que termine la transición y se cumplan al menos 1500 ms de exposición desde la estabilización. La exposición y los efectos se solapan. En 15 aciertos con reloj simulado y muestreo cada 10 ms, la secuencia completa desde el clic hasta el avance duró entre 3,88 y 4,35 s, con media de 4,12 s.
- Compilación correcta con processing-java --build. Partidas aisladas de 0, 5 y 10 aciertos terminaron en 0 %, 50 % y 100 %. Se comprobaron los tiempos, los clics repetidos, la pista, los errores, vencimientos, retorno, permanencia entre fases, límite de partículas y reinicio durante el halo. Se revisó un fotograma a mitad del fundido.
- El estudiante verificó la sincronización antes de iniciar el bloque 8.

### Bloque 8, paso 1 · 27 de diciembre de 2026
- Con asistencia de IA (Codex) se modificaron Juego.pde, Pantallas.pde y Tarjeta.pde. RESULTADO reutiliza el retrato final y porcentajeMemoria(). reflexionFinal() selecciona uno de los cinco textos. Las diez tarjetas estáticas conservan su fotografía, número y año. Cada contorno y símbolo corresponde al resultado por ID del recuerdo.
- Título y subtítulo centrados en y = 82 y 127. Pergamino de 748 × 120 en (450, 158). Tarjetas de 140 × 122 en x = 450, 602, 754, 906 y 1058 e y = 294 y 428. Leyenda en y = 578 y botones solo visuales en y = 631.
- Compilación correcta con processing-java --build. Partidas simuladas de 0, 5 y 10 aciertos llegaron a RESULTADO tras el último aviso o animación. Se contrastaron fotografías, años, números, registros por ID, contornos, barra, retrato y porcentaje. Se verificaron los cinco textos para los once porcentajes, los relojes detenidos y la ausencia de animaciones pendientes. Clics en tarjetas y botones sin acción. Revisada la captura del 50 %.
- El estudiante verificó la composición en Processing.

### Bloque 8, paso 2 · 27 de diciembre de 2026
- Con asistencia de IA (Codex) se modificaron Juego.pde y Temporizador.pde. Los botones de RESULTADO comparten la detección de pulsación y liberación de Boton. Salir detiene ambos relojes y llama a exit() de Processing.
- reiniciarPartida() sustituye a reiniciarProgreso(). Se llama al construir Juego después de cargar los recursos y al confirmar «Volver a jugar». Prepara dos mezclas independientes de los recuerdos en memoria, crea tarjetas nuevas y restablece resultados, progreso, retrato, pista, relojes, hitos y efectos antes de mostrar INICIO. «Comenzar» abre CAMINO sin volver a mezclar.
- Compilación correcta con processing-java --build. En una instancia con ratón y reloj simulados se completaron tres partidas consecutivas del 100 %, 0 % y 50 % con la pista disponible en cada una. Se comprobaron los dos reinicios, errores y vencimientos, las diez asociaciones y preguntas sin duplicados, recursos originales, indicadores, animaciones, cancelaciones y clics rápidos.
- Otra prueba temporal abrió una ventana de Processing en RESULTADO y simuló la pulsación y liberación sobre «Salir». Processing confirmó el cierre y el proceso terminó con código 0. No se incorporaron controles de prueba al proyecto.
- El estudiante confirmó el cierre del bloque 8.

### Bloque 9, pasos 1 y 2 · 27 de diciembre de 2026
- Inventario de data/sonidos/ sin cambios en los recursos. La pista ambiental es musica_ambiental.mp3 (115,032 s). Quedan sin integrar acierto.mp3, boton.mp3, error.mp3, particulas.mp3, rebote.mp3, recuperacion.mp3, tiempo_agotado.mp3 y volteo.mp3.
- Con asistencia de IA (Codex) se creó Sonido.pde y se modificó FragmentosDeMemoria.pde. Tras instalar Processing Sound 2.4.0, processing-java --build compiló el proyecto correctamente.
- setup() carga un único SoundFile sin caché, inicia loop() y aplica inmediatamente amp(0.15) porque el arranque restablece la amplitud. La pista queda fuera de draw() y de reiniciarPartida(). Si falta el archivo o falla el audio se informa por consola. dispose() detiene la música y libera la referencia antes de completar el cierre de Processing.
Se comprobó el bucle natural sin saltos manuales. A los 119 s la pista seguía activa en el segundo 4 de la siguiente repetición. Se comprobó la liberación al pulsar Salir y al enviar el evento de cierre de ventana.
- En tres partidas simuladas consecutivas con 10, 0 y 5 aciertos se comprobó que la pista seguía activa, con la misma instancia y sin retrocesos de posición durante las fases, animaciones, resultados y dos reinicios. La amplitud medida al principio y al final fue 0,15.
- El estudiante confirmó la música ambiental antes del paso 3.

### Bloque 9, paso 3 · 27 de diciembre de 2026
- Con asistencia de IA (Codex) se modificaron Sonido.pde, FragmentosDeMemoria.pde, Juego.pde y Tarjeta.pde. Se conservan los nueve MP3. setup() carga cada pista una vez. Sound 2.4.0 dejó la amplitud en 1 con play(1, volumen), por lo que se aplica amp() inmediatamente después de play().

| Archivo | Duración en segundos | Amplitud medida | Inicio |
|---|---:|---:|---|
| musica_ambiental.mp3 | 115,032 | 0,15 | Inicio del juego, en bucle |
| boton.mp3 | 0,496 | 0,40 inicial | Confirmación de botón o hito activo. Ajuste posterior a 0,05 |
| volteo.mp3 | 1,032 | 0,65 | Giro colectivo, ida y regreso |
| rebote.mp3 | 2,520 | 0,45 | Primer cruce físico del destino en la ida |
| acierto.mp3 | 2,064 | 0,80 | Registro del acierto |
| error.mp3 | 2,247 | 0,65 | Inicio de la vibración |
| particulas.mp3 | 2,038 | 0,60 | Inicio de la emisión |
| recuperacion.mp3 | 4,128 | 0,75 | Inicio del fundido del retrato y avance de memoria |
| tiempo_agotado.mp3 | 0,993 | 0,65 | Aviso narrativo al vencer el plazo de respuesta |

- El volteo supera los 800 ms del giro, el error supera los 1500 ms del aviso y la recuperación supera ampliamente los 700 ms del fundido. Rebote, acierto y partículas también pueden solaparse con eventos posteriores del mismo turno. Se detienen las colas al concluir el giro colectivo, resolver el turno o reiniciar antes de sonar el botón. Salir no espera al audio.
- Compilación correcta con processing-java. En tres partidas con reloj y ratón simulados (10, 0 y 5 aciertos) se midieron 29 confirmaciones, 33 volteos, 15 aciertos con un rebote, una emisión y una recuperación cada uno, 10 errores y 5 vencimientos. Se probaron pista, plazo ampliado, cierres manual y automático de la memorización, cancelaciones, pulsaciones repetidas y dos reinicios. La música conservó instancia, avance y amplitud. Salir y el evento de cierre de ventana liberaron las pistas con audio activo.
- Pendiente de escucha en Processing para comprobar mezcla, sincronización perceptiva y posibles cortes. Las mediciones internas no evalúan la salida acústica.
- Tras la escucha del estudiante, se redujo con asistencia de IA (Codex) la amplitud compartida de botones e hitos en Sonido.pde del 40 % al 5 %. El estudiante verificó la integración y el ajuste.

### Bloque 9, paso 4 · 27 de diciembre de 2026
- Con asistencia de IA (Codex) se modificaron Sonido.pde, Boton.pde y Juego.pde. Sonido conserva dos preferencias de sesión, activas al abrir el juego. La música alterna entre amplitudes 0 y 0,15 sin detener el bucle. Al desactivar los efectos se detienen las pistas activas y se descartan eventos nuevos hasta su reactivación.
- Boton dibuja una nota en (1138, 76) y un altavoz en (1190, 76), con diámetro de 42 px y una diagonal al silenciar. Juego superpone los controles en las seis pantallas y reserva la pulsación hasta soltar, sin sonido de confirmación. Las preferencias sobreviven a «Volver a jugar» y no se escriben en disco.
- Compilación correcta con processing-java. Cuatro partidas con reloj y ratón simulados llegaron a RESULTADO con ambos canales activos (10 aciertos), solo efectos (0), solo música (10) y ambos silenciados (5). Se comprobaron cancelaciones, cambios durante memorización y animaciones, pista, vencimientos, reinicios, continuidad de la pista, amplitudes, botón al 5 %, corte de efectos sin reanudación y cierre por ambas vías.
- Se revisaron capturas de los controles activos y silenciados en los seis estados. Pendiente de comprobación visual, funcional y auditiva del estudiante. Las pruebas internas no verifican la salida acústica.

### Bloque 10, paso 2 · Revisión visual
- Con asistencia de IA (Codex) se cambiaron en Juego.pde los centros de música a (1123, 88) y efectos a (1175, 88). Los seis estados comparten los botones de 42 px y sus áreas de clic.
- En Hito.pde el aro exterior de las fases completadas usa CONTORNO_HITO_COMPLETADO (#647B48) y pasa de 5 a 2,5 px. Se conservan ACIERTO, el disco, la numeración, el halo activo y los hitos bloqueados.
- Compilación correcta con processing-java. Se comprobaron los límites circulares y se revisaron capturas de las seis esquinas superiores derechas con los controles activos y silenciados, sin solapamientos, y del camino con el segundo hito activo. Cuatro partidas simuladas completaron las cinco fases con las cuatro configuraciones de audio. Se verificaron cambios durante las animaciones y conservación de preferencias al volver a jugar.

### Bloque 10, paso 3 · Resultados por fase e identidad
- Con asistencia de IA (Codex) se modificaron Juego.pde, Hito.pde y Pantallas.pde. recuperadosEnFase() consulta los dos relatos de la fase en ordenRecuerdos y cuenta los resultados RECUPERADO por ID. No se guarda otro contador. CAMINO solo dibuja etiquetas de fases completadas. La quinta sigue conduciendo directamente a RESULTADO.
- Indicadores de 48 × 26 px centrados 57 px bajo cada hito, fondo verde oscuro, esquinas de 5 px y Cormorant Garamond Bold de 22 px en crema. reflexionFinal() revela el nombre Daniel únicamente al 100 %.
- Compilación correcta con processing-java. Cinco partidas simuladas con pista, errores, vencimientos y aciertos, incluidos tres reinicios y una secuencia de 0/2, 1/2, 2/2, 0/2 y 2/2. Se comprobaron los cinco cálculos, las etiquetas visibles en cada regreso al camino y las reflexiones de los once porcentajes. Capturas revisadas sin cortes en los indicadores ni en las dos líneas del pergamino.

### Bloque 10, paso 4 · Revisión funcional general

Revisión con asistencia de IA (Codex). Compilación correcta con processing-java --build. Sin cambios en los PDE ni en los recursos. Se usaron pruebas temporales fuera del proyecto, sin controles de depuración. No se reprodujeron errores críticos ni funcionales inequívocos con los datos actuales.

#### Ejecución en ventanas reales
- Processing 4.3.3, Sound 2.4.0, Java2D, 1280 × 720, ratón automatizado y reloj real. Se recorrió desde INICIO hasta el segundo relato tras un acierto. En dos ejecuciones adicionales se fijó RESULTADO directamente para cerrar con Salir y con el evento de ventana. Ambas liberaron el audio y terminaron con código 0.
- Medias de los primeros 20 dibujos por pantalla, en ms, medidas dentro de draw(). INICIO 97, CAMINO 86, INSTRUCCIONES 89, MEMORIZACION 100 y RECUPERACION 96 y 89 en los dos relatos. RESULTADO 99 en dos muestras de 20 tras cinco dibujos iniciales. Muestras breves de cuatro dibujos por etapa del acierto entre 89 y 103 ms. No equivalen a FPS sostenidos ni predicen el rendimiento en otro equipo.

#### Simulaciones aisladas con el código compilado
- Una instancia, 11 partidas, 10 reinicios mediante Volver a jugar. Aciertos en orden 10, 0, 1, 2, 3, 4, 6, 7, 8, 9 y 5. Los 110 relatos dieron 55 aciertos, 42 errores y 13 vencimientos. Se alcanzaron los once porcentajes. Se comprobaron número, año, foto, borde por ID, barra, reflexiones y Daniel solo al 100 %. Se conservaron las asociaciones, los dos relatos por fase y los indicadores hasta RESULTADO. Se verificaron los reinicios de progreso, retrato, pista, relojes, partículas y estados de hitos.
- Reloj simulado. Memorización anticipada y automática a 40 s, giro de 800 ms. Pista al quedar 1 ms de 30 s, saldo de 15001 ms, segundo uso bloqueado. También se probó con 1 s restante y al vencer. Si al soltar o detener el reloj ya queda cero, vence el plazo. Si queda 1 ms al detenerlo, se acepta la selección. Los avisos duraron 1500 ms. Se contrastaron los colores a 10, 5 y 0 s, el cruce del límite del entero de millis() y la ausencia de saldos negativos en los casos probados.
- Clics repetidos, arrastres dentro y fuera y entre elementos, hitos inactivos, tarjeta recuperada, error sobre una tarjeta correcta del turno siguiente, liberación tras cambiar de turno y controles de sonido durante animaciones. Se comprobó que los intentos cancelados ensayados no emitieron efectos ni resolvieron el turno.
- Dos series de 10000 parejas de mezclas, la segunda con creación de tarjetas. En esta última hubo 9982 órdenes de tarjetas distintos y 10103 coincidencias de posición entre ambos órdenes sobre 100000 comparaciones. Cada permutación contenía los diez ID. Es una comprobación de coherencia, no una prueba estadística de independencia.
- Diez casillas a 30, 60 y 120 FPS simulados y con saltos de 5 s. Ida, regreso y vibración, giro a 399/400/800 ms, un rebote por ida, dimensiones dentro de la ventana y retorno exacto. Los 55 aciertos emitieron 45 partículas escalonadas cada uno. Se verificaron puntos de origen, extinción, salto de 2 s durante la emisión, una transición de 700 ms y limpieza. Se contrastó la huella de píxeles del retrato original. Los tiempos simulados no miden rendimiento gráfico.
- Nueve reproductores reales, cuatro combinaciones de sonido y preferencias conservadas. Se comprobaron amplitudes internas, botón al 5 %, música al 15 % o cero, avance sin reinicio, secuencias de efectos y parada al silenciar. No se escuchó la salida física.
- Memoria Java usada tras solicitar GC, en MiB, en las once partidas con audio y renderizado fuera de pantalla: 365, 367, 371, 375, 377, 379, 375, 375, 377, 377 y 379. En otra serie de 101 reinicios directos con dibujo y sonido simulado, 313 al inicio y 309 en los índices 25, 50, 75 y 100. Sin crecimiento continuo demostrado. No se midió memoria nativa ni una sesión de varias horas.

#### Revisión estática e incidencias reservadas
- Juego.reiniciarPartida() usa dos copias mezcladas por Fisher-Yates. Los recursos se cargan al inicio. La selección se valida por ID y se cierra con el reloj detenido. Los estados de respuesta evitan nuevas resoluciones. Se revisaron las fórmulas de barras y segundos, el halo, los símbolos y la leyenda, la amortiguación y los límites de seguridad. Las operaciones con PVector en Tarjeta.integrar() crean objetos temporales. No se ha demostrado que sean un cuello de botella.
- **Técnica, pausa del primer acierto.** En Juego.pde, confirmarRespuesta(), seleccionar la primera respuesta correcta. Se espera iniciar el giro con prontitud. El clic tardó 835 ms. En Personaje.pde, prepararTransicion() y retratoConFiltro(), preparar por separado el 10 % tardó 693–838 ms en cuatro muestras. BLUR síncrono precede al viaje. Evaluar preparar y reutilizar niveles fuera del clic midiendo memoria y arranque, sin cambiar la secuencia.
- **Técnica, coste de dibujo.** En Juego.dibujar() y las funciones de Pantallas.pde, recorrer las pantallas y medir draw(). Frente al objetivo de 60 FPS (16,7 ms por cuadro), las medias fueron 86–100 ms en este entorno. Posibles factores son el renderizador y el escalado reiterado del fondo de 4752 × 3168 y otras imágenes. Confirmar con perfilado local antes de valorar copias al tamaño de uso. No se cambió la apariencia.
- **Técnica preventiva, datos externos.** Recuerdo.pde, cargarRecuerdos(), comprueba cantidad y campos pero no unicidad de ID. Con dos filas del mismo ID, Juego.resultados compartiría una clave y la segunda respuesta podría quedar sin selección válida. Deducción estática, no reproducida con el CSV válido. Valorar validar la unicidad al importar si se sustituyen los datos.

El estudiante validó las pruebas del paso 4 en Processing sin ralentizaciones perceptibles durante la partida.

### Bloque 10, paso 5.1 · Cambios descartados

Con asistencia de IA (Codex) se estudiaron e implementaron optimizaciones de arranque y dibujo, una caché de difuminado y una comprobación adicional de identificadores duplicados. Por decisión del estudiante se revirtieron todos los cambios del paso 5.1, incluida la validación adicional, y se eliminaron las dos imágenes derivadas. La versión actual recupera el código del paso 4 (45cff92) y genera el difuminado mediante BLUR de Processing a partir del retrato original.

La espera al arrancar no justificaba añadir recursos ni complejidad. El estudiante no percibió problemas de rendimiento durante las partidas. Por el carácter académico del proyecto se priorizan la sencillez, la legibilidad, la organización y la comprensión del código.

### Bloque 10, pasos 5.2 y 5.3 · Limpieza, simplificación y organización

Se unificaron ambos pasos tras validar la restauración. Con asistencia de IA (Codex) se revisaron las doce pestañas y se modificaron Configuracion.pde, Hito.pde, Juego.pde, Pantallas.pde, Sonido.pde y Tarjeta.pde. El conjunto pasó de 2088 a 2067 líneas físicas.

- Se eliminó la búsqueda de la tarjeta correcta que solo utilizaban las pruebas externas. El juego sigue contrastando los ID al confirmar. Los hitos tienen tres estados definitivos, bloqueado, activo y completado, recogidos en ESPECIFICACIONES.md.
- Se agruparon los atributos de Juego por función, se aclaró el nombre del botón de instrucciones y se separó el cierre. Se conservaron las inicializaciones, comprobaciones de tiempo, datos narrativos y variables físicas.
- Se centralizaron fondo y marco, centro del retrato y destino de las luces, caras y márgenes de las tarjetas, carga y parada de pistas. Se mantuvieron las dimensiones propias de las barras y la confirmación de los sonidos en cada evento.
- Compilación correcta con processing-java antes y después. Con la misma semilla, reloj y ratón simulados, cuatro partidas consecutivas dieron 100 %, 0 %, 100 % y 50 % en ambas versiones. Se comprobó la navegación por las seis pantallas, las dos mezclas, los relojes, la pista, los vencimientos, los aciertos y errores, los indicadores, las animaciones, el fundido, la revelación del nombre y los reinicios. Coincidió la huella conjunta de los píxeles de 175 fotogramas por versión, calculada en memoria.
- Se probaron las cuatro configuraciones con reproductores reales y se midieron sus amplitudes. Salir y el cierre de ventana liberaron las pistas en dos ejecuciones de Processing. Las huellas de los 31 archivos de data/ permanecieron intactas. Pendiente de comprobación visual, funcional y auditiva del estudiante. No se inició la revisión de comprensión de la arquitectura.

## Bloque 10, paso 8 — Revisión documental de recursos e IA

- Con asistencia de Codex se contrastaron el código, el CSV, los metadatos, los ZIP y las fichas enlazadas desde data/fondos/Urls_recursos.txt. De 31 archivos, se cargan 28 (14 imágenes, 4 TTF, 9 MP3 y un CSV). Los dos ZIP y el TXT son documentales. El informe y las referencias provisionales se entregan en la conversación.
- Las nueve fotos de acontecimientos enlazan a Wikimedia Commons, con condiciones distintas por obra. Pendiente aclarar la autoría de 05_mundial_espana.jpg (Anthony Stanley en la ficha y Shayne Robinson en los metadatos), documentar posibles ediciones y confirmar la ficha y licencia del marco 1905691. Conservar los créditos específicos, incluido el del Ministerio de la Presidencia para Felipe VI.
- Las fichas de Pixabay del fondo verde, retrato y nueve audios indican Pixabay Content License. Conservar justificantes de descarga, especialmente el de Faded Memories, registrado en Content ID. Los MP3 carecen de etiquetas ID3 iniciales y finales de autoría. Los cuatro TTF coinciden byte a byte con los estáticos de sus ZIP. Conservar ambos avisos de copyright y los textos SIL OFL 1.1.
- Los metadatos C2PA de camino_memoria.png y 03_crisis_financiera.png indican generación con ChatGPT (gpt-image). La crisis es una recreación. Pendiente documentar instrucciones, material de partida y retoques, así como la elaboración de los relatos y del collage del WIP. La interfaz dinámica se dibuja en Processing.
- Separar decisiones, aportaciones y pruebas manuales del estudiante de la asistencia de ChatGPT y de la generación, modificación, depuración, pruebas y documentación de código con Codex. Confirmar con el profesorado el criterio del 60 % original, sin estimar porcentajes de autoría. Distinguir las fuentes consultadas ahora de las utilizadas durante el desarrollo.
- Solo revisión documental. Sin cambios en los PDE ni en data/. Quedan pendientes la validación del estudiante y la bibliografía definitiva de la memoria.


## Bloque 10, paso 9 — Última revisión del código

- Con asistencia de Codex se revisaron las doce pestañas y se añadieron cabeceras breves en castellano. Se aclararon las unidades, la mezcla Fisher-Yates, el control de los turnos, la ley de Hooke, la segunda ley de Newton, Euler semiimplícito y la sincronización de luces, retrato y sonido.
- Se separó el dibujo de la memorización del selector de pantallas. Se simplificaron la selección del control de sonido, el volumen fijo de la música y la liberación de la pista. Se usaron circle(), QUARTER_PI y textFont() con tamaño, y se evitaron operaciones repetidas en la lectura del CSV y la medición de la pista. Sin cambios en parámetros físicos, tiempos, recursos ni dependencias.
- Respecto a da2efef, las líneas de código pasan de 1643 a 1642, los comentarios de 219 a 246 y las líneas en blanco de 205 a 217. Total de 2067 a 2105.
- Compilación correcta con processing-java antes y después. Cuatro partidas por versión con reloj y clics simulados recorrieron las seis pantallas y cinco fases con resultados del 100 %, 0 %, 100 % y 50 %. Se comprobaron los relojes, la pista, los resultados, los movimientos, las partículas, el fundido de 700 ms, la nitidez, el nombre Daniel y el reinicio. Coincidió la huella conjunta de 175 fotogramas por versión.
- Se probaron las cuatro combinaciones de sonido y las amplitudes de reproducción. Dos ejecuciones con ventana liberaron el audio al salir por botón y al cerrar la ventana. Las huellas SHA-256 de los 31 archivos de data/ permanecieron intactas. Pruebas fuera del proyecto.
- Pendiente de validación visual, funcional y auditiva del estudiante. No se ha iniciado la preparación de la entrega ni la redacción de la memoria.
