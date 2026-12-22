// Recursos gráficos
PImage fondoVerde;
PImage marcoPantalla;

// Paleta cromática del videojuego
final color VERDE_OSCURO = #17271E;
final color VERDE_OLIVA = #40532B;
final color MARRON = #59432E;
final color DORADO = #C4A36A;
final color PERGAMINO = #DEC49A;
final color CREMA = #F0DFC0;
final color ACIERTO = #85A451;
final color ERROR = #A85442;


// Carga de los recursos gráficos
void cargarRecursos() {
  fondoVerde = loadImage("fondos/fondo_verde.jpg");
  marcoPantalla = loadImage("interfaz/marco_pantalla.png");
}