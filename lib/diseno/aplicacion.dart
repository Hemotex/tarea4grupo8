// Importa los widgets visuales de Material Design
import 'package:flutter/material.dart';
// Importa la pantalla InicioScreen para navegar desde el menú lateral
import 'package:taller7seman7grupo8/diseno/inicio.dart';
// Importa la pantalla PerfilScreen para navegar y mostrar los datos del usuario
import 'package:taller7seman7grupo8/diseno/perfil.dart';
// Importa la pantalla ConfiguracionScreen para navegar desde el menú lateral
import 'package:taller7seman7grupo8/diseno/configuracion.dart';
// Importa la pantalla LoginScreen para regresar al inicio tras cerrar sesión
import 'package:taller7seman7grupo8/diseno/login.dart';

// Pantalla principal sin estado que muestra el AppBar, Drawer y bienvenida
class AplicacionScreen extends StatelessWidget {
  // Declara la propiedad inmutable que almacena el nombre del usuario autenticado
  final String usuario;

  // Constructor constante de AplicacionScreen que exige el parámetro usuario
  const AplicacionScreen({super.key, required this.usuario});

  // Indica que se sobrescribe el método build de StatelessWidget
  @override
  // Construye la interfaz de la pantalla principal
  Widget build(BuildContext context) {
    // Retorna un Scaffold con AppBar, menú lateral Drawer y cuerpo central
    return Scaffold(
      // Barra superior titulada "Aplicación" con botón automático de menú
      appBar: AppBar(title: const Text('APLICACION')),
      // Menú lateral desplegable con cabecera azul y 4 opciones
      drawer: Drawer(
        // Lista desplazable para la cabecera y las opciones del menú
        child: ListView(
          // Elimina el padding superior para pegar la cabecera al borde
          padding: EdgeInsets.zero,
          // Elementos que componen el menú lateral
          children: [
            // Cabecera azul del menú lateral con avatar y nombre del Grupo 8
            const DrawerHeader(
              // Aplica color azul de fondo a la cabecera
              decoration: BoxDecoration(color: Colors.blue),
              // Organiza el círculo blanco y el texto en columna
              child: Column(
                // Alinea los elementos a la izquierda
                crossAxisAlignment: CrossAxisAlignment.start,
                // Separa verticalmente el avatar y el texto
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                // Widgets dentro de la cabecera
                children: [
                  // Círculo blanco superior tipo avatar
                  CircleAvatar(
                    // Radio de 28 píxeles
                    radius: 28,
                    // Color blanco del círculo
                    backgroundColor: Colors.white,
                  ), // Cierra el widget CircleAvatar
                  // Etiqueta de texto con la identificación del Grupo 8 en la cabecera azul
                  Text(
                    // Texto mostrado en el encabezado
                    'USUARIO Grupo #8',
                    // Estilo blanco, tamaño 16 y negrita
                    style: TextStyle(
                      // Color blanco del texto
                      color: Colors.white,
                      // Tamaño de fuente 16
                      fontSize: 16,
                      // Peso de fuente en negrita
                      fontWeight: FontWeight.bold,
                    ), // Cierra el objeto TextStyle de la cabecera
                  ), // Cierra el widget Text de la cabecera
                ], // Cierra la lista children de la columna de DrawerHeader
              ), // Cierra el widget Column de DrawerHeader
            ), // Cierra el widget DrawerHeader
            // Opción 1 del Drawer: Inicio
            ListTile(
              // Ícono de inicio a la izquierda
              leading: const Icon(Icons.home_outlined),
              // Título de la opción Inicio
              title: const Text('Inicio'),
              // Cierra el menú lateral y navega hacia la pantalla InicioScreen
              onTap: () {
                // Cierra el menú lateral desplegado actualmente
                Navigator.pop(context);
                // Apila la ruta de InicioScreen permitiendo volver con la flecha atrás
                Navigator.push(
                  // Pasa el contexto actual para realizar la navegación
                  context,
                  // Construye la transición estándar hacia la pantalla InicioScreen
                  MaterialPageRoute(
                    // Retorna una instancia constante de InicioScreen
                    builder: (context) => const InicioScreen(),
                  ), // Cierra el constructor de MaterialPageRoute
                ); // Cierra la llamada a Navigator.push
              }, // Cierra la función anónima del evento onTap
            ), // Cierra el ListTile de la opción Inicio
            // Opción 2 del Drawer: Perfil
            ListTile(
              // Ícono de perfil a la izquierda
              leading: const Icon(Icons.person_outline),
              // Título de la opción Perfil
              title: const Text('Perfil'),
              // Cierra el menú lateral y navega hacia PerfilScreen enviando el usuario
              onTap: () {
                // Cierra el menú lateral desplegado actualmente
                Navigator.pop(context);
                // Apila la ruta hacia PerfilScreen pasando el nombre de usuario
                Navigator.push(
                  // Pasa el contexto actual para ejecutar la navegación
                  context,
                  // Construye la transición estándar hacia PerfilScreen
                  MaterialPageRoute(
                    // Instancia PerfilScreen con el parámetro requerido usuario
                    builder: (context) => PerfilScreen(usuario: usuario),
                  ), // Cierra el constructor de MaterialPageRoute
                ); // Cierra la llamada a Navigator.push
              }, // Cierra la función anónima del evento onTap de Perfil
            ), // Cierra el ListTile de la opción Perfil
            // Opción 3 del Drawer: Configuración
            ListTile(
              // Ícono de configuración a la izquierda
              leading: const Icon(Icons.settings_outlined),
              // Título de la opción Configuración
              title: const Text('Configuración'),
              // Cierra el menú lateral y navega hacia la pantalla ConfiguracionScreen
              onTap: () {
                // Cierra el menú lateral desplegado actualmente
                Navigator.pop(context);
                // Apila la ruta de ConfiguracionScreen permitiendo volver con la flecha atrás
                Navigator.push(
                  // Pasa el contexto actual para realizar la navegación
                  context,
                  // Construye la transición estándar hacia la pantalla ConfiguracionScreen
                  MaterialPageRoute(
                    // Retorna una instancia constante de ConfiguracionScreen
                    builder: (context) => const ConfiguracionScreen(),
                  ), // Cierra el constructor de MaterialPageRoute de Configuración
                ); // Cierra la llamada a Navigator.push de Configuración
              }, // Cierra la función anónima del evento onTap de Configuración
            ), // Cierra el ListTile de la opción Configuración
            // Opción 4 del Drawer: Cerrar sesión
            ListTile(
              // Ícono de salida a la izquierda
              leading: const Icon(Icons.logout),
              // Título de la opción Cerrar sesión
              title: const Text('Cerrar sesión'),
              // Cierra el Drawer, solicita confirmación y redirige a LoginScreen si se acepta
              onTap: () async {
                // Cierra el menú lateral desplegado actualmente
                Navigator.pop(context);
                // Muestra el diálogo de confirmación y espera la decisión del usuario
                final bool? confirmarSalida = await showDialog<bool>(
                  // Usa el BuildContext de la pantalla para desplegar el diálogo modal
                  context: context,
                  // Construye el diálogo recibiendo su propio BuildContext independiente
                  builder: (BuildContext dialogContext) {
                    // Retorna un AlertDialog de confirmación para cerrar la sesión
                    return AlertDialog(
                      // Título mostrado en la parte superior del cuadro de diálogo
                      title: const Text('Cerrar sesión'),
                      // Mensaje descriptivo que pregunta si se desea cerrar la sesión
                      content: const Text('¿Deseas cerrar la sesión?'),
                      // Lista de botones de acción disponibles en el diálogo
                      actions: [
                        // Botón Cancelar para abortar el cierre de sesión
                        TextButton(
                          // Configura el color azul en el texto del botón Cancelar
                          style: TextButton.styleFrom(
                            // Mantiene el estilo visual azul para la acción secundaria
                            foregroundColor: Colors.blue,
                          ), // Cierra el estilo TextButton.styleFrom de Cancelar
                          // Callback ejecutado al presionar el botón Cancelar
                          onPressed: () {
                            // Cierra únicamente el AlertDialog devolviendo false como resultado
                            Navigator.pop(dialogContext, false);
                          }, // Cierra el callback onPressed del botón Cancelar
                          // Texto visible en el botón de cancelación
                          child: const Text('Cancelar'),
                        ), // Cierra el widget TextButton de Cancelar
                        // Botón Salir para confirmar el cierre de sesión y volver al Login
                        ElevatedButton(
                          // Configura el botón Salir con el estilo visual azul de la aplicación
                          style: ElevatedButton.styleFrom(
                            // Color de fondo azul para resaltar la acción principal
                            backgroundColor: Colors.blue,
                            // Color blanco para el texto del botón Salir
                            foregroundColor: Colors.white,
                          ), // Cierra el estilo ElevatedButton.styleFrom de Salir
                          // Callback ejecutado al presionar el botón Salir
                          onPressed: () {
                            // Cierra el AlertDialog devolviendo true para confirmar la salida
                            Navigator.pop(dialogContext, true);
                          }, // Cierra el callback onPressed del botón Salir
                          // Texto visible en el botón de confirmación de salida
                          child: const Text('Salir'),
                        ), // Cierra el widget ElevatedButton de Salir
                      ], // Cierra la lista actions del AlertDialog
                    ); // Cierra el widget AlertDialog
                  }, // Cierra el callback builder de showDialog
                ); // Cierra la llamada asíncrona await showDialog
                // Verifica que se haya confirmado Salir y que el contexto siga montado
                if (confirmarSalida == true && context.mounted) {
                  // Navega a LoginScreen eliminando todas las rutas anteriores de la pila
                  Navigator.pushAndRemoveUntil(
                    // Usa el BuildContext verificado de la pantalla principal
                    context,
                    // Crea una nueva ruta hacia una instancia nueva de LoginScreen
                    MaterialPageRoute(
                      // Construye una instancia constante de LoginScreen
                      builder: (context) => const LoginScreen(),
                    ), // Cierra el constructor de MaterialPageRoute de LoginScreen
                    // Predicado que retorna false para eliminar toda la pila previa
                    (route) => false,
                  ); // Cierra la llamada a Navigator.pushAndRemoveUntil
                } // Cierra el bloque condicional if de confirmación de salida
              }, // Cierra la función asíncrona del evento onTap de Cerrar sesión
            ), // Cierra el ListTile de la opción Cerrar sesión
          ], // Cierra la lista children de ListView
        ), // Cierra el widget ListView del Drawer
      ), // Cierra el widget Drawer
      // Cuerpo centrado con el ícono y el saludo personalizado de bienvenida
      body: Center(
        // Columna para apilar el ícono y el saludo personalizado
        child: Column(
          // Centra los elementos verticalmente en el cuerpo
          mainAxisAlignment: MainAxisAlignment.center,
          // Widgets mostrados en el centro de la pantalla
          children: [
            // Ícono superior similar al de documento/tarjeta de la guía
            const Icon(
              // Tipo de ícono de documento con líneas
              Icons.article_outlined,
              // Tamaño del ícono en píxeles
              size: 64,
              // Color gris azulado sobrio para el ícono
              color: Colors.blueGrey,
            ), // Cierra el widget constante Icon
            // Espacio vertical de 12 píxeles entre el ícono y el texto
            const SizedBox(height: 12),
            // Texto central con el saludo personalizado para el usuario
            Text(
              // Mensaje exacto de saludo personalizado con el nombre de usuario
              'Bienvenido, $usuario',
              // Tamaño de letra legible en el centro usando estilo constante
              style: const TextStyle(fontSize: 16),
            ), // Cierra el widget Text del saludo personalizado
          ], // Cierra la lista children de Column
        ), // Cierra el widget Column
      ), // Cierra el widget Center
    ); // Cierra el widget Scaffold de AplicacionScreen
  } // Cierra el método build de AplicacionScreen
} // Cierra la clase AplicacionScreen
