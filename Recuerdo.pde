// Datos permanentes del acontecimiento, independientes del número de tarjeta.
class Recuerdo {
  final int id, anio, edad;
  final String acontecimiento, imagen, recuerdo, pista;
  final PImage fotografia;

  // Una fila del CSV y su fotografía forman un único recuerdo.
  Recuerdo(TableRow fila) {
    id = Integer.parseInt(campo(fila, "id"));
    anio = Integer.parseInt(campo(fila, "anio"));
    edad = Integer.parseInt(campo(fila, "edad"));
    acontecimiento = campo(fila, "acontecimiento");
    imagen = campo(fila, "imagen");
    recuerdo = campo(fila, "recuerdo");
    pista = campo(fila, "pista");

    String ruta = "acontecimientos/" + imagen;
    fotografia = loadImage(ruta);
    if (fotografia == null || fotografia.width <= 0 || fotografia.height <= 0) {
      throw new IllegalArgumentException("No se pudo leer data/" + ruta);
    }
  }

  // Identifica los campos sin contenido antes de utilizarlos.
  private String campo(TableRow fila, String nombre) {
    String valor = fila.getString(nombre);
    if (valor == null || trim(valor).isEmpty()) {
      throw new IllegalArgumentException("Campo vacío: " + nombre);
    }
    return trim(valor);
  }
}

// Se ejecuta al crear el juego en setup. Nunca entrega una colección parcial.
Recuerdo[] cargarRecuerdos(int cantidad) {
  String ruta = "datos/recuerdos.csv";
  String contexto = "data/" + ruta;
  try {
    Table tabla = loadTable(ruta, "header,csv");
    if (tabla == null) throw new IllegalArgumentException("No se pudo abrir la tabla");
    if (tabla.getRowCount() != cantidad) {
      throw new IllegalArgumentException("Se esperaban " + cantidad + " registros y hay " + tabla.getRowCount());
    }
    Recuerdo[] datos = new Recuerdo[cantidad];
    for (int i = 0; i < cantidad; i++) {
      contexto = "data/" + ruta + ", fila " + (i + 2);
      datos[i] = new Recuerdo(tabla.getRow(i));
    }
    return datos;
  } catch (RuntimeException error) {
    println("Error al cargar " + contexto + ": " + error.getMessage());
    return new Recuerdo[0];
  }
}