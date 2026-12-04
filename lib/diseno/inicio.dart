// Importa el paquete principal de Material Design de Flutter
import 'package:flutter/material.dart';

// Define la clase InicioScreen como un widget sin estado (StatelessWidget)
class InicioScreen extends StatelessWidget {
  // Define el constructor constante de InicioScreen con llave opcional
  const InicioScreen({super.key});

  // Sobrescribe el método build para construir la interfaz visual de la pantalla
  @override
  // Declara el método build que retorna un Widget usando el contexto recibido
  Widget build(BuildContext context) {
    // Retorna un Scaffold que estructura la barra superior y el cuerpo de la vista
    return Scaffold(
      // Configura la barra superior AppBar de la pantalla de inicio
      appBar: AppBar(
        // Define el título "Inicio" mostrado en la barra superior
        title: const Text('Inicio'),
        // Establece el fondo azul para mantener el estilo visual de la aplicación
        backgroundColor: Colors.blue,
        // Establece el color blanco para el texto e íconos de la barra superior
        foregroundColor: Colors.white,
      ), // Cierra el widget AppBar
      // Define el cuerpo principal centrado horizontal y verticalmente
      body: const Center(
        // Organiza el ícono y el texto en una columna vertical
        child: Column(
          // Centra los elementos hijos verticalmente en el eje principal
          mainAxisAlignment: MainAxisAlignment.center,
          // Centra los elementos hijos horizontalmente en el eje cruzado
          crossAxisAlignment: CrossAxisAlignment.center,
          // Lista de widgets hijos mostrados dentro de la columna
          children: [
            // Muestra el ícono de casa (Icons.home) con estilo azul
            Icon(
              // Especifica el ícono de inicio de Material Icons
              Icons.home,
              // Establece un tamaño de 64 píxeles para destacar el ícono
              size: 64,
              // Aplica color azul acorde al diseño visual de la aplicación
              color: Colors.blue,
            ), // Cierra el widget Icon
            // Agrega una separación vertical de 12 píxeles entre el ícono y el texto
            SizedBox(height: 12),
            // Muestra el texto principal de la pantalla de inicio
            Text(
              // Cadena de texto exacta solicitada para esta pantalla
              'Pantalla de Inicio',
              // Configura el estilo tipográfico del texto
              style: TextStyle(
                // Define el tamaño de fuente en 18 píxeles
                fontSize: 18,
                // Aplica grosor medio para mejorar la lectura del título
                fontWeight: FontWeight.w500,
              ), // Cierra el objeto TextStyle
            ), // Cierra el widget Text
          ], // Cierra la lista children de Column
        ), // Cierra el widget Column
      ), // Cierra el widget Center
    ); // Cierra el widget Scaffold
  } // Cierra el método build
} // Cierra la clase InicioScreen
