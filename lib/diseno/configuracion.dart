// Importa el paquete principal de Material Design de Flutter
import 'package:flutter/material.dart';

// Define la clase ConfiguracionScreen como un widget con estado (StatefulWidget)
class ConfiguracionScreen extends StatefulWidget {
  // Define el constructor constante de ConfiguracionScreen con llave opcional
  const ConfiguracionScreen({super.key});

  // Sobrescribe el método createState para vincular el estado del widget
  @override
  // Crea y retorna la instancia privada de State asociada a ConfiguracionScreen
  State<ConfiguracionScreen> createState() => _ConfiguracionScreenState();
} // Cierra la clase ConfiguracionScreen

// Define la clase de estado privada que administra las opciones de configuración
class _ConfiguracionScreenState extends State<ConfiguracionScreen> {
  // Almacena el estado booleano inicial del interruptor de notificaciones en true
  bool _notificaciones = true;
  // Almacena el estado booleano inicial del interruptor de modo oscuro en false
  bool _modoOscuro = false;
  // Almacena el estado booleano inicial del interruptor de sonido en true
  bool _sonido = true;

  // Sobrescribe el método build para construir la interfaz visual de la pantalla
  @override
  // Declara el método build que retorna un Widget usando el contexto recibido
  Widget build(BuildContext context) {
    // Retorna un Scaffold que estructura la barra superior y el cuerpo de la vista
    return Scaffold(
      // Configura la barra superior AppBar de la pantalla de configuración
      appBar: AppBar(
        // Habilita explícitamente la flecha de retroceso automática al navegar aquí
        automaticallyImplyLeading: true,
        // Define el título "Configuración" mostrado en la barra superior
        title: const Text('Configuración'),
        // Establece el fondo azul para mantener el estilo visual de la aplicación
        backgroundColor: Colors.blue,
        // Establece el color blanco para el texto e íconos de la barra superior
        foregroundColor: Colors.white,
      ), // Cierra el widget AppBar
      // Centra el contenido en la pantalla permitiendo desplazamiento si es necesario
      body: Center(
        // Permite desplazar la vista verticalmente en pantallas pequeñas sin desbordar
        child: SingleChildScrollView(
          // Aplica un relleno uniforme de 16 píxeles alrededor del contenido
          padding: const EdgeInsets.all(16),
          // Organiza el encabezado visual y los tres interruptores en columna
          child: Column(
            // Centra los elementos hijos verticalmente en el eje principal
            mainAxisAlignment: MainAxisAlignment.center,
            // Centra los elementos hijos horizontalmente en el eje cruzado
            crossAxisAlignment: CrossAxisAlignment.center,
            // Lista de widgets hijos mostrados dentro de la columna principal
            children: [
              // Muestra el ícono de configuración (Icons.settings) con estilo azul
              const Icon(
                // Especifica el ícono de engranaje de Material Icons
                Icons.settings,
                // Establece un tamaño de 64 píxeles igual que en Inicio y Perfil
                size: 64,
                // Aplica color azul acorde al diseño visual de la aplicación
                color: Colors.blue,
              ), // Cierra el widget Icon
              // Agrega una separación vertical de 12 píxeles entre el ícono y el título
              const SizedBox(height: 12),
              // Muestra el texto principal de la pantalla de configuración
              const Text(
                // Cadena de texto solicitada para identificar la pantalla
                'Configuración',
                // Configura el estilo tipográfico del título
                style: TextStyle(
                  // Define el tamaño de fuente en 18 píxeles
                  fontSize: 18,
                  // Aplica negrita para destacar el título principal
                  fontWeight: FontWeight.bold,
                ), // Cierra el objeto TextStyle
              ), // Cierra el widget Text
              // Agrega una separación vertical de 24 píxeles antes de los interruptores
              const SizedBox(height: 24),
              // Primer control SwitchListTile para activar o desactivar notificaciones
              SwitchListTile(
                // Muestra un ícono azul representativo de notificaciones a la izquierda
                secondary: const Icon(
                  // Especifica el ícono de campana de notificaciones
                  Icons.notifications_outlined,
                  // Aplica el color azul institucional de la aplicación
                  color: Colors.blue,
                ), // Cierra el widget Icon de notificaciones
                // Define la etiqueta de texto del interruptor de notificaciones
                title: const Text('Notificaciones'),
                // Asigna el valor booleano actual del estado _notificaciones
                value: _notificaciones,
                // Define el color azul cuando el interruptor está encendido
                activeTrackColor: Colors.blue,
                // Se ejecuta cuando el usuario cambia el estado del interruptor
                onChanged: (bool valor) {
                  // Llama a setState para actualizar el estado y redibujar la vista
                  setState(() {
                    // Asigna el nuevo valor booleano recibido a _notificaciones
                    _notificaciones = valor;
                  }); // Cierra la llamada a setState de notificaciones
                }, // Cierra la función onChanged de notificaciones
              ), // Cierra el SwitchListTile de Notificaciones
              // Segundo control SwitchListTile para activar o desactivar el modo oscuro
              SwitchListTile(
                // Muestra un ícono azul representativo del modo oscuro a la izquierda
                secondary: const Icon(
                  // Especifica el ícono de luna para el modo oscuro
                  Icons.dark_mode_outlined,
                  // Aplica el color azul institucional de la aplicación
                  color: Colors.blue,
                ), // Cierra el widget Icon de modo oscuro
                // Define la etiqueta de texto del interruptor de modo oscuro
                title: const Text('Modo oscuro'),
                // Asigna el valor booleano actual del estado _modoOscuro
                value: _modoOscuro,
                // Define el color azul cuando el interruptor está encendido
                activeTrackColor: Colors.blue,
                // Se ejecuta cuando el usuario cambia el estado del interruptor
                onChanged: (bool valor) {
                  // Llama a setState para actualizar el estado y redibujar la vista
                  setState(() {
                    // Asigna el nuevo valor booleano recibido a _modoOscuro
                    _modoOscuro = valor;
                  }); // Cierra la llamada a setState de modo oscuro
                }, // Cierra la función onChanged de modo oscuro
              ), // Cierra el SwitchListTile de Modo oscuro
              // Tercer control SwitchListTile para activar o desactivar el sonido
              SwitchListTile(
                // Muestra un ícono azul representativo del sonido a la izquierda
                secondary: const Icon(
                  // Especifica el ícono de volumen para el sonido
                  Icons.volume_up_outlined,
                  // Aplica el color azul institucional de la aplicación
                  color: Colors.blue,
                ), // Cierra el widget Icon de sonido
                // Define la etiqueta de texto del interruptor de sonido
                title: const Text('Sonido'),
                // Asigna el valor booleano actual del estado _sonido
                value: _sonido,
                // Define el color azul cuando el interruptor está encendido
                activeTrackColor: Colors.blue,
                // Se ejecuta cuando el usuario cambia el estado del interruptor
                onChanged: (bool valor) {
                  // Llama a setState para actualizar el estado y redibujar la vista
                  setState(() {
                    // Asigna el nuevo valor booleano recibido a _sonido
                    _sonido = valor;
                  }); // Cierra la llamada a setState de sonido
                }, // Cierra la función onChanged de sonido
              ), // Cierra el SwitchListTile de Sonido
            ], // Cierra la lista children de Column
          ), // Cierra el widget Column
        ), // Cierra el widget SingleChildScrollView
      ), // Cierra el widget Center
    ); // Cierra el widget Scaffold
  } // Cierra el método build
} // Cierra la clase _ConfiguracionScreenState
