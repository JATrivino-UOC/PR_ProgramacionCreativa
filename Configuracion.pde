/*
 * Configuración gráfica compartida por las seis pantallas.
 * Define la paleta y carga las imágenes y las tipografías.
 */

// Imágenes y protagonista.
PImage fondoVerde;
PImage fondoCamino;
PImage marcoPantalla;
Personaje personaje;

// Las partículas llegan al centro del retrato, en píxeles.
final PVector CENTRO_RETRATO = new PVector(250, 334);

// Tipografías.
PFont fuenteTitulo;
PFont fuenteTexto;
PFont fuenteCursiva;
PFont fuenteNegrita;

// Colores de la interfaz.
final color VERDE_OSCURO = #17271E;
final color VERDE_OLIVA = #40532B;
final color MARRON = #59432E;
final color DORADO = #C4A36A;
final color PERGAMINO = #DEC49A;
final color CREMA = #F0DFC0;
final color ACIERTO = #85A451;
final color ERROR = #A85442;

// setup() carga estos recursos una sola vez, aunque se vuelva a jugar.
void cargarRecursos() {
  fondoVerde = loadImage("fondos/fondo_verde.jpg");
  fondoCamino = loadImage("fondos/camino_memoria.png");
  marcoPantalla = loadImage("interfaz/marco_pantalla.png");

  personaje = new Personaje(loadImage("personaje/retrato.jpg"));

  fuenteTitulo = createFont("fuentes/Cinzel-Bold.ttf", 64);
  fuenteTexto = createFont("fuentes/CormorantGaramond-Regular.ttf", 28);
  fuenteCursiva = createFont("fuentes/CormorantGaramond-Italic.ttf", 28);
  fuenteNegrita = createFont("fuentes/CormorantGaramond-Bold.ttf", 28);
}
