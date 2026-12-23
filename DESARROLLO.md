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
- [ ] Paso 4: retrato y difuminado inicial implementados. Pendiente de comprobación visual por el estudiante.
- [ ] Paso 5: clase `Boton` y botón «Comenzar».

### Referencia del paso 3
`Configuracion.pde`: PFont fuenteTitulo, fuenteTexto, fuenteCursiva, fuenteNegrita. En `cargarRecursos()`, cargar las fuentes previstas en ESPECIFICACIONES.md con `createFont` (título 64, textos 28). Conservar carga del fondo y marco.
`Pantallas.pde`: `dibujarInicio()` dibuja fondo y marco y llama a `dibujarTituloInicio()`. Esta última usa `pushStyle()`/`popStyle()`, alineación CENTER,CENTER, Cinzel Bold tamaño 60, dorado, título en dos líneas centradas en (390,185) y (390,260). Separador dorado a y=320, segmentos x=150–375 y 405–630 con rombo central en x=390. Frase en cursiva crema tamaño 30, líneas centradas en (390,365) y (390,400): «Nuestros recuerdos nos hacen» / «quienes somos.» Dejar espacio derecho para retrato. Adaptar solo si es necesario tras comprobar los recursos y con aprobación del usuario.

## Bloques posteriores (pendientes)
- Camino y navegación entre estados.
- Instrucciones.
- CSV y fotografías de acontecimientos (obtención y licencias).
- Memorización, asignación aleatoria y temporizador de 40 s.
- Recuperación, orden aleatorio de recuerdos, cinco fases, ayuda global, temporizador, resultado por recuerdo.
- Animación de tarjetas y física; partículas; difuminado progresivo.
- Resultado final y reinicio.
- Música y efectos sonoros.
- Pruebas de flujo completo, tiempos agotados, ayuda, errores, aciertos, reinicio y límites de interacción.
- Revisión de clases, funciones, comentarios, fuentes, licencias y documentación de asistencia de IA.

## Cuestiones pendientes
- Comprobar el encuadre, el marco y el difuminado inicial del paso 4 en Processing.
- Confirmar interpretación académica del mínimo 60 % original respecto a IA. No darlo por resuelto.
- Preparar recursos para pantallas posteriores, con procedencia y licencias.
- Definir detalles visuales de las transiciones y nombre del personaje si se decide mostrarlo.

## Registro
Añadir entradas breves con tarea, archivos modificados, comprobaciones reales y siguiente paso. No marcar como verificado algo que el usuario aún no ha probado.

### Bloque 2, paso 4
- Con asistencia de IA (Codex) se creó Personaje.pde y se integró el retrato en Configuracion.pde y Pantallas.pde. La foto cuadrada de data/personaje/retrato.jpg conserva sus proporciones, con marco de pergamino y giro de 4 grados.
- Se corrigieron tres nombres en data/fondos/Urls_recursos.txt conservando los enlaces.
- La recuperación empieza al 0 %. Solo se filtra una copia cuando cambia el nivel de difuminado. Al 100 % se muestra el original. La conexión con los aciertos queda para la mecánica de recuperación.
- Revisados el código y las rutas. Pendiente de validación visual por el estudiante antes del paso 5 (botón «Comenzar»).