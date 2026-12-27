// Recursos gráficos
PImage fondoVerde;
PImage fondoCamino;
PImage marcoPantalla;
Personaje personaje;

// Centro común del retrato en recuperación y resultado, y destino de las luces.
final PVector CENTRO_RETRATO = new PVector(250, 334);

// Recursos tipográficos
PFont fuenteTitulo;
PFont fuenteTexto;
PFont fuenteCursiva;
PFont fuenteNegrita;

// Paleta cromática del videojuego
final color VERDE_OSCURO = #17271E;
final color VERDE_OLIVA = #40532B;
final color MARRON = #59432E;
final color DORADO = #C4A36A;
final color PERGAMINO = #DEC49A;
final color CREMA = #F0DFC0;
final color ACIERTO = #85A451;
final color ERROR = #A85442;


// Carga de los recursos gráficos y tipográficos
void cargarRecursos() {
  fondoVerde = loadImage("fondos/fondo_verde.jpg");
  fondoCamino = loadImage("fondos/camino_memoria.png");
  marcoPantalla = loadImage("interfaz/marco_pantalla.png");

  // Prepara el retrato una sola vez al iniciar la aplicación.
  personaje = new Personaje(loadImage("personaje/retrato.jpg"));

  // Tipografías
  fuenteTitulo = createFont("fuentes/Cinzel-Bold.ttf", 64);
  fuenteTexto = createFont("fuentes/CormorantGaramond-Regular.ttf", 28);
  fuenteCursiva = createFont("fuentes/CormorantGaramond-Italic.ttf", 28);
  fuenteNegrita = createFont("fuentes/CormorantGaramond-Bold.ttf", 28);
}
