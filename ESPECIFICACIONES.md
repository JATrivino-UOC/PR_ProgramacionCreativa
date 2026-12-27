# Fragmentos de Memoria — Especificaciones vigentes

## 1. Concepto
Videojuego experimental de la UOC sobre la relación entre memoria e identidad. Un personaje ficticio sufre amnesia tras un accidente. El jugador ayuda a reconstruir su historia vinculando recuerdos personales con acontecimientos de la memoria colectiva. A su vez, el jugador debe recurrir a su propia memoria visual y asociativa. El rostro difuminado es una metáfora de la pérdida de recuerdos, no una afirmación clínica sobre la identidad de personas con amnesia.

Referencias: Strange Horticulture (estética, interfaz y paleta cromática) y Before I Forget (memoria e identidad). Mantener la estética del collage del WIP, pero no su antigua mecánica de ordenar cronológicamente.

## 2. Requisitos técnicos
- Processing en modo Java, íntegramente.
- Clases y funciones, código estructurado y comentado.
- Al menos un fenómeno físico real: fuerzas, aceleración, amortiguación y oscilaciones de tarjetas; se prevén también partículas.
- Al menos dos estados; se han definido seis principales.
- Interacción mediante ratón.
- Mínimo 60 % de código original según enunciado; interpretación del uso de IA pendiente de aclaración.
- Resolución aprobada: 1280 × 720 (16:9).

## 3. Mecánica definitiva
1. Diez imágenes de acontecimientos históricos fijos, siempre las mismas. Cada partida asigna aleatoriamente cada acontecimiento a un número único del 1 al 10. Los números se muestran en posiciones fijas, en dos filas de cinco (1–5 y 6–10). El jugador memoriza la asociación foto–número; no se ordenan acontecimientos cronológicamente.
2. Observación durante un máximo de 40 segundos. Se muestran fotografía, número y año. Existe un botón para terminar antes («Estoy preparado»). Al terminar, las tarjetas se voltean y solo muestran su número. No se puede volver a la pantalla de observación durante la partida.
3. Cinco fases, cada una con dos recuerdos independientes, uno detrás de otro. Los diez recuerdos aparecen en orden aleatorio, sin repetirlos, independientemente de la cronología y de la numeración asignada.
4. Cada turno presenta un recuerdo personal del personaje. El jugador identifica el acontecimiento relacionado y recuerda qué número tenía. Selecciona una tarjeta mediante un clic. Un único intento por recuerdo. Límite de respuesta: 30 segundos. Al seleccionar se detiene el temporizador durante las animaciones.
5. Una única ayuda para toda la partida, solicitada libremente antes de responder, en cualquier recuerdo activo. Muestra una segunda pista personal más concreta, sin revelar el número ni la fotografía. Añade 15 segundos al tiempo restante y no penaliza la recuperación. El botón queda deshabilitado tras utilizarla.
6. La tarjeta elegida viaja hacia el centro mientras se voltea. En destino realiza dos o tres oscilaciones mediante fuerza elástica y amortiguación. Bloquear clics durante la animación.
7. Acierto: revelar la fotografía, iluminar el marco en verde y emitir partículas doradas hacia el retrato. Al llegar, reducir progresivamente el difuminado del rostro y aumentar la recuperación un 10 %. La tarjeta vuelve a su posición con una animación de giro; queda mostrando solo el número, marco verde y deshabilitada.
8. Error: marco rojizo y vibración. No revelar la imagen incorrecta. La tarjeta regresa a su posición con su número, y sigue disponible para futuros recuerdos si no estaba recuperada. Sin incremento de recuperación. No hay reintento.
9. Tiempo agotado: recuerdo no recuperado, mensaje breve del personaje y paso al siguiente; sin cambio del retrato ni de la recuperación.
10. Tras el primer recuerdo de una fase, pasar automáticamente al segundo una vez terminadas las animaciones y mensajes. Tras el segundo, regresar al camino y habilitar el siguiente hito; el jugador pulsa manualmente para entrar. Sin límite temporal en el camino. Avance por las fases independiente de los aciertos. Tras el quinto hito completado, mostrar el resultado final (la transición exacta puede ajustarse con el usuario).
11. Resultado global: 10 % por recuerdo acertado, de 0 a 100 %. No usar puntuación competitiva, ni mensajes de victoria/derrota. Mostrar retrato con nitidez correspondiente a los aciertos, porcentaje, reflexión del personaje y las diez imágenes del juego con número y año, con marco verde para las recuperadas y rojizo para las no recuperadas. Botones «Volver a jugar» y «Salir». Nueva partida reinicia todos los estados, ayuda, tiempos y asignaciones aleatorias.

## 4. Estados y pantallas
- INICIO: título, frase «Nuestros recuerdos nos hacen quienes somos.», retrato completamente difuminado y botón «Comenzar».
- CAMINO: paisaje y cinco hitos; mostrar fase actual iluminada, completadas y pendientes. El primer acceso presenta el recorrido antes de instrucciones y memorización. En accesos posteriores, solo permite el siguiente hito habilitado.
- CAMINO usa el paisaje `data/fondos/camino_memoria.png`, el marco ornamental y el título «El camino de la memoria». Processing dibuja cinco círculos marrones con borde dorado y números crema. Centros iniciales en orden de fase: (120, 318), (350, 420), (625, 485), (890, 300) y (1170, 365). Radio inicial de 30 píxeles.
- Cada hito puede estar bloqueado (tonos atenuados), activo (halo dorado y doble contorno) o completado (anillo verde e indicador de recuerdos recuperados). Solo el activo admite clics. Al comenzar está activo el primero. Tras resolver los dos relatos de cada fase se completa el hito y se activa directamente el siguiente. Al terminar la quinta fase se pasa a RESULTADO.
- INSTRUCCIONES: explicar mecánica, límites de tiempo, única ayuda, recuperación e interacción. «Comenzar a memorizar» abre MEMORIZACION. La cuenta atrás empieza al mostrar las fotografías.
- MEMORIZACION: diez fotos en dos filas de cinco, números fijos, años y cuenta atrás de 40 segundos; botón «Estoy preparado» para terminar antes. Volteo y acceso al primer recuerdo/fase según flujo aprobado del camino.
- RECUPERACION: retrato y barra de recuperación, indicador de fase, recuerdo personal, zona central de animación, diez tarjetas numeradas, botón de ayuda y temporizador de 30 segundos. Mantener posiciones de las tarjetas. Diferenciar progreso de fases y porcentaje de aciertos.
- RESULTADO: resumen descrito en la mecánica.

No introducir ordenación cronológica, pistas ilimitadas ni reintentos. Las transiciones concretas aún pueden ajustarse visualmente sin cambiar estas reglas.

## 5. Personaje y datos
Personaje ficticio de 40 años, nacido aproximadamente en 1986 (ambientación 2026), español, residente en Madrid, padres, hermano menor, pareja e hijos. Estudios universitarios, trabajador por cuenta ajena. Amnesia tras accidente. Se propone no revelar su nombre hasta el final con recuperación completa; nombre pendiente de elegir. Los recuerdos deben ser coherentes con su biografía.

Datos aprobados (ID interno permanente independiente del número aleatorio):

| ID | Año | Acontecimiento | Edad aprox. | Recuerdo inicial | Pista |
|---|---:|---|---:|---|---|
| 1 | 2001 | Torres Gemelas | 15 | Recuerdo llegar del instituto y encontrar a mi madre viendo las noticias. Decía que aquello tenía que ser una película o una broma de mal gusto. | Las imágenes que veíamos en televisión llegaban desde Nueva York. |
| 2 | 2002 | Entrada en circulación del euro | 16 | Mi padre me regaló unas monedas nuevas. Recuerdo que me costaba calcular cuánto dinero llevaba realmente en el bolsillo. | Durante un tiempo seguíamos calculando todos los precios en pesetas. |
| 3 | 2008 | Crisis financiera | 22 | Estaba terminando mis estudios universitarios. Me preocupaba no encontrar trabajo y escuchaba constantemente que muchas empresas estaban cerrando. | En las noticias hablaban de la quiebra de grandes bancos y de la crisis inmobiliaria. |
| 4 | 2009 | Obama llega a la presidencia | 23 | Recuerdo hablar con mis compañeros sobre un acontecimiento que podía cambiar la historia. Todos parecíamos tener esperanza en el futuro. | Estados Unidos tenía por primera vez un presidente afroamericano. |
| 5 | 2010 | España gana el Mundial | 24 | Aquella noche salí con mis amigos. Las calles estaban llenas de gente celebrando algo que nunca habíamos conseguido. | Nunca olvidaré aquel gol de Iniesta. |
| 6 | 2014 | Proclamación de Felipe VI | 28 | Recuerdo estar viendo la televisión con mis padres. Mi padre comentaba que había vivido el comienzo del reinado anterior y que ahora estábamos presenciando un nuevo capítulo de la historia de España. | Aquel día, el príncipe de Asturias sucedió a su padre como rey de España. |
| 7 | 2019 | Incendio de Notre-Dame | 33 | Mi pareja y yo habíamos visitado aquel lugar unos años antes. Nos entristeció ver cómo las llamas destruían parte de un edificio que tanto nos había impresionado. | Era una de las catedrales más conocidas de París. |
| 8 | 2020 | Pandemia de COVID-19 | 34 | Recuerdo pasar semanas encerrado en casa con mis hijos. Intentábamos explicarles por qué no podían salir a jugar con sus amigos. | Todas las tardes salíamos al balcón a aplaudir a los sanitarios. |
| 9 | 2021 | Erupción volcánica de La Palma | 35 | Mis hijos me preguntaban cómo era posible que aquellas personas tuvieran que abandonar sus casas sin saber si podrían regresar algún día. | La lava avanzaba por una de las islas Canarias. |
| 10 | 2022 | Invasión rusa de Ucrania | 36 | Recuerdo que en el colegio de mis hijos organizaron una recogida de alimentos y ropa para familias que habían tenido que abandonar su país. | Muchas de aquellas familias huían de la invasión rusa. |

El registro 3 (Crisis financiera, 2008) utiliza `data/acontecimientos/03_crisis_financiera.png`. Es una composición visual generada mediante IA con ChatGPT y no constituye una fotografía histórica original.

El archivo `data/datos/recuerdos.csv` contiene diez registros en UTF-8 con la cabecera `id,anio,acontecimiento,edad,imagen,recuerdo,pista`. El separador es la coma y los textos se delimitan con comillas dobles. El campo `imagen` identifica el archivo en `data/acontecimientos/`. Revisar ambigüedad de recuerdos 3, 4 y 10 durante pruebas. Fotografías reconocibles y con procedencia/licencia documentada; evitar imágenes gráficas. 

## 6. Lenguaje visual y recursos
Estética clásica de archivo de recuerdos: verde oscuro texturizado, dorado envejecido, pergamino, marrón y crema, ornamentación discreta. Fondos externos, elementos dinámicos programados. Retrato ficticio nítido de hombre de unos 40 años, encuadre vertical 3:4, aproximadamente 600 × 800, fondo neutro/oscuro y tonos cálidos. El difuminado se controla mediante Processing a partir de una única fotografía original; no aplicar desenfoque acumulativo sobre el original. Usar copias/caché si necesario para evitar coste excesivo por fotograma. Transición progresiva ligada a las partículas.

| Constante | Color |
|---|---|
| VERDE_OSCURO | #17271E |
| VERDE_OLIVA | #40532B |
| MARRON | #59432E |
| DORADO | #C4A36A |
| PERGAMINO | #DEC49A |
| CREMA | #F0DFC0 |
| ACIERTO | #85A451 |
| ERROR | #A85442 |

Tipografías previstas: Cinzel Bold para títulos, Cormorant Garamond Regular para texto, Italic para recuerdos y Bold para botones. Conservar licencias. Recursos iniciales previstos: `data/fondos/fondo_verde.jpg`, `data/interfaz/marco_pantalla.png` (interior transparente), `data/personaje/retrato.jpg`, `data/fuentes/Cinzel-Bold.ttf`, `CormorantGaramond-Regular.ttf`, `CormorantGaramond-Italic.ttf`, `CormorantGaramond-Bold.ttf`. Verificar los nombres reales.

## 7. Arquitectura prevista
Archivo principal `FragmentosDeMemoria.pde`: setup, draw, delegación de entradas. `Configuracion.pde`: constantes y carga de recursos. `Juego.pde`: clase Juego, estado, progreso y partida. `Pantallas.pde`: funciones de representación. `Hito.pde` representa cada fase del camino y su estado visual. Crear gradualmente `Tarjeta.pde`, `Recuerdo.pde`, `Personaje.pde`, `Boton.pde`, `Particula.pde`, `Temporizador.pde`, `Sonido.pde`. No crear archivos o clases vacías por adelantado. Las funciones existentes `cargarRecursos()`, `dibujarInicio()` y `dibujarTituloInicio()` deben conservarse o adaptarse justificadamente.

Fenómeno físico: fuerza de muelle hacia el destino, aceleración, velocidad y amortiguación para provocar oscilaciones reales de tarjetas. Partículas doradas que se desplazan hacia el rostro en aciertos. La animación de giro no debe revelar una tarjeta incorrecta.

Sonido (última etapa): música ambiental lenta, melancólica y misteriosa, efectos suaves de papel, rebotes, acierto, error y tiempo agotado; botón de sonido. Seleccionar recursos con licencia y documentar procedencia.
