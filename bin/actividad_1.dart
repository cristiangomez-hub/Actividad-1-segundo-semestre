import 'dart:io';

class Libro {
  final String _titulo;
  bool _disponibilidad = true;

  Libro(this._titulo);

  String get titulo => _titulo;
  bool get disponibilidad => _disponibilidad;

  void prestamo(){
    _disponibilidad = false;
  }
}

class Usuario {
  final String _nombre;

  Usuario(this._nombre);

  String get nombre => _nombre;
}

class Biblioteca {
  void prestamoLibro(Libro libro, Usuario usuario){
    if (libro.disponibilidad){
      libro.prestamo();
      print("${usuario.nombre} pidió el libro '${libro.titulo}'");
    }else {
      print('El libro ${libro.titulo} no está en existencia');
    }
  }
}

void main(){
  stdout.write('Ingrese su nombre: ');
  String nombreUsuario = stdin.readLineSync()!;

  stdout.write('Ingrese el nombre del libro que desee obtener: ');
  String tituloLibro = stdin.readLineSync()!;

  Usuario usuario1 = Usuario(nombreUsuario);
  Libro libro1 = Libro(tituloLibro);
  Biblioteca biblioteca = Biblioteca();

  biblioteca.prestamoLibro(libro1, usuario1);
}