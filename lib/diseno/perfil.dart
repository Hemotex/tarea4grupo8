// Importa el paquete principal de Material Design de Flutter
import 'package:flutter/material.dart';

// Define la clase PerfilScreen como un widget sin estado (StatelessWidget)
class PerfilScreen extends StatelessWidget {
  // Declara la propiedad inmutable que almacena el nombre del usuario
  final String usuario;

  // Constructor constante que exige el parámetro nombrado usuario
  const PerfilScreen({super.key, required this.usuario});

  // Sobrescribe el método build para construir la interfaz visual de la pantalla
  @override
  // Declara el método build que retorna un Widget usando el contexto recibido
  Widget build(BuildContext context) {
    // Retorna un Scaffold que estructura la barra superior y el cuerpo de la vista
    return Scaffold(
      // Configura la barra superior AppBar de la pantalla de perfil
      appBar: AppBar(
        // Define el título "Perfil" mostrado en la barra superior
        title: const Text('Perfil'),
        // Establece el fondo azul para mantener el estilo visual de la aplicación
        backgroundColor: Colors.blue,
        // Establece el color blanco para el texto e íconos de la barra superior
        foregroundColor: Colors.white,
      ), // Cierra el widget AppBar
      // Define el cuerpo principal centrado horizontal y verticalmente
      body: Center(
        // Organiza el ícono y los textos informativos en una columna vertical
        child: Column(
          // Centra los elementos hijos verticalmente en el eje principal
          mainAxisAlignment: MainAxisAlignment.center,
          // Centra los elementos hijos horizontalmente en el eje cruzado
          crossAxisAlignment: CrossAxisAlignment.center,
          // Lista de widgets hijos mostrados dentro de la columna
          children: [
            // Muestra el ícono circular de cuenta de usuario (Icons.account_circle)
            const Icon(
              // Especifica el ícono de perfil de usuario de Material Icons
              Icons.account_circle,
              // Establece un tamaño de 64 píxeles para el ícono de perfil
              size: 64,
              // Aplica color azul acorde al diseño visual de la aplicación
              color: Colors.blue,
            ), // Cierra el widget Icon
            // Agrega una separación vertical de 12 píxeles después del ícono
            const SizedBox(height: 12),
            // Muestra el encabezado informativo "Datos del usuario"
            const Text(
              // Cadena de texto fija solicitada para la sección de perfil
              'Datos del usuario',
              // Configura el estilo tipográfico del encabezado
              style: TextStyle(
                // Define el tamaño de fuente en 18 píxeles
                fontSize: 18,
                // Aplica negrita para resaltar el subtítulo de datos
                fontWeight: FontWeight.bold,
              ), // Cierra el objeto TextStyle
            ), // Cierra el widget Text de encabezado
            // Agrega una separación vertical de 8 píxeles entre ambos textos
            const SizedBox(height: 8),
            // Muestra el nombre del usuario recibido mediante interpolación de cadena
            Text(
              // Cadena de texto dinámica con el valor de la propiedad usuario
              'Usuario: $usuario',
              // Configura el estilo tipográfico del texto del usuario
              style: const TextStyle(
                // Define el tamaño de fuente en 16 píxeles
                fontSize: 16,
              ), // Cierra el objeto TextStyle
            ), // Cierra el widget Text del usuario
          ], // Cierra la lista children de Column
        ), // Cierra el widget Column
      ), // Cierra el widget Center
    ); // Cierra el widget Scaffold
  } // Cierra el método build
} // Cierra la clase PerfilScreen
