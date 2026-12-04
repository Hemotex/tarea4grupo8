// Importa los componentes visuales de Material Design para localizar íconos y widgets
import 'package:flutter/material.dart';
// Importa el paquete de pruebas de widgets de Flutter
import 'package:flutter_test/flutter_test.dart';
// Importa el archivo principal de la aplicación para instanciar MyApp en las pruebas
import 'package:taller7seman7grupo8/main.dart';

// Función auxiliar asíncrona que inicia sesión con credenciales válidas en el WidgetTester
Future<void> iniciarSesionValida(WidgetTester tester) async {
  // Carga el widget raíz MyApp en el entorno de pruebas
  await tester.pumpWidget(const MyApp());
  // Ingresa el usuario válido en el primer campo de texto del formulario
  await tester.enterText(find.byType(TextField).at(0), 'usuario');
  // Ingresa la contraseña válida en el segundo campo de texto del formulario
  await tester.enterText(find.byType(TextField).at(1), '1234');
  // Presiona el botón Ingresar para validar las credenciales
  await tester.tap(find.text('Ingresar'));
  // Espera a que finalice la animación de navegación hacia AplicacionScreen
  await tester.pumpAndSettle();
} // Cierra la función auxiliar iniciarSesionValida

// Función principal que agrupa y ejecuta las pruebas de widgets de la aplicación
void main() {
  // Prueba 1: verifica que la pantalla inicial muestre correctamente el formulario de Login
  testWidgets('Visualización de la pantalla Login', (WidgetTester tester) async {
    // Renderiza el widget raíz MyApp que inicia en LoginScreen
    await tester.pumpWidget(const MyApp());
    // Comprueba que se muestre el título LOGIN en el AppBar
    expect(find.text('LOGIN'), findsOneWidget);
    // Comprueba que exista el campo con etiqueta Usuario
    expect(find.text('Usuario'), findsOneWidget);
    // Comprueba que exista el campo con etiqueta Contraseña
    expect(find.text('Contraseña'), findsOneWidget);
    // Comprueba que se muestre el botón Ingresar
    expect(find.widgetWithText(ElevatedButton, 'Ingresar'), findsOneWidget);
  }); // Cierra la prueba de visualización de Login

  // Prueba 2: verifica el inicio de sesión válido y el saludo personalizado en AplicacionScreen
  testWidgets('Inicio de sesión válido y saludo personalizado', (
    // Recibe la instancia de WidgetTester para interactuar con la interfaz
    WidgetTester tester,
  ) async {
    // Ejecuta el flujo completo de inicio de sesión con usuario y 1234
    await iniciarSesionValida(tester);
    // Comprueba que se haya navegado a la pantalla con título APLICACION
    expect(find.text('APLICACION'), findsOneWidget);
    // Comprueba que el cuerpo muestre el saludo personalizado con el usuario ingresado
    expect(find.text('Bienvenido, usuario'), findsOneWidget);
  }); // Cierra la prueba de inicio de sesión y saludo personalizado

  // Prueba 3: verifica la navegación hacia Inicio desde el Drawer y el regreso mediante retroceso
  testWidgets('Navegación a Inicio y regreso', (WidgetTester tester) async {
    // Inicia sesión para ubicarse en AplicacionScreen
    await iniciarSesionValida(tester);
    // Toca el ícono del menú hamburguesa para abrir el Drawer
    await tester.tap(find.byIcon(Icons.menu));
    // Espera a que termine la animación de apertura del Drawer
    await tester.pumpAndSettle();
    // Toca la opción Inicio dentro del menú lateral Drawer
    await tester.tap(find.text('Inicio'));
    // Espera a que finalice el cierre del Drawer y la navegación a InicioScreen
    await tester.pumpAndSettle();
    // Comprueba que el AppBar muestre el título Inicio
    expect(find.text('Inicio'), findsOneWidget);
    // Comprueba que se muestre el ícono Icons.home en InicioScreen
    expect(find.byIcon(Icons.home), findsOneWidget);
    // Comprueba que se muestre el texto Pantalla de Inicio
    expect(find.text('Pantalla de Inicio'), findsOneWidget);
    // Presiona la flecha de retroceso del AppBar para volver a AplicacionScreen
    await tester.pageBack();
    // Espera a que concluya la animación de regreso
    await tester.pumpAndSettle();
    // Comprueba que se haya regresado a AplicacionScreen verificando su título
    expect(find.text('APLICACION'), findsOneWidget);
    // Comprueba que siga visible el saludo personalizado en la pantalla principal
    expect(find.text('Bienvenido, usuario'), findsOneWidget);
  }); // Cierra la prueba de navegación a Inicio y regreso

  // Prueba 4: verifica la navegación hacia Perfil y la visualización del nombre del usuario
  testWidgets('Navegación a Perfil y visualización del usuario', (
    // Recibe la instancia de WidgetTester para simular interacciones
    WidgetTester tester,
  ) async {
    // Inicia sesión para ubicarse en AplicacionScreen
    await iniciarSesionValida(tester);
    // Toca el ícono del menú hamburguesa para desplegar el Drawer
    await tester.tap(find.byIcon(Icons.menu));
    // Espera a que finalice la animación de apertura del Drawer
    await tester.pumpAndSettle();
    // Toca la opción Perfil dentro del menú lateral Drawer
    await tester.tap(find.text('Perfil'));
    // Espera a que finalice la navegación hacia PerfilScreen
    await tester.pumpAndSettle();
    // Comprueba que el AppBar muestre el título Perfil
    expect(find.text('Perfil'), findsOneWidget);
    // Comprueba que se muestre el ícono de perfil Icons.account_circle
    expect(find.byIcon(Icons.account_circle), findsOneWidget);
    // Comprueba que se muestre el texto Datos del usuario
    expect(find.text('Datos del usuario'), findsOneWidget);
    // Comprueba que se muestre el nombre del usuario recibido desde Login
    expect(find.text('Usuario: usuario'), findsOneWidget);
  }); // Cierra la prueba de navegación a Perfil y visualización del usuario

  // Prueba 5: verifica la navegación a Configuración, estados iniciales y regreso
  testWidgets(
    // Descripción legible de la prueba de navegación a Configuración y regreso
    'Navegación a Configuración, estados iniciales y regreso',
    // Función asíncrona de prueba que recibe el controlador WidgetTester
    (WidgetTester tester) async {
      // Inicia sesión con las credenciales válidas para entrar a AplicacionScreen
      await iniciarSesionValida(tester);
      // Toca el ícono del menú hamburguesa para desplegar el Drawer lateral
      await tester.tap(find.byIcon(Icons.menu));
      // Espera a que concluya la animación de apertura del Drawer
      await tester.pumpAndSettle();
      // Toca la opción Configuración dentro del menú lateral Drawer
      await tester.tap(find.text('Configuración'));
      // Espera a que termine el cierre del Drawer y la carga de ConfiguracionScreen
      await tester.pumpAndSettle();
      // Comprueba que el título Configuración aparezca en AppBar y en el cuerpo
      expect(find.text('Configuración'), findsNWidgets(2));
      // Comprueba que se muestre el ícono de engranaje Icons.settings
      expect(find.byIcon(Icons.settings), findsOneWidget);
      // Obtiene el widget SwitchListTile correspondiente a Notificaciones
      final SwitchListTile switchNotificaciones = tester.widget<SwitchListTile>(
        // Localiza el SwitchListTile cuyo texto es Notificaciones
        find.widgetWithText(SwitchListTile, 'Notificaciones'),
      ); // Cierra la obtención de switchNotificaciones
      // Obtiene el widget SwitchListTile correspondiente a Modo oscuro
      final SwitchListTile switchModoOscuro = tester.widget<SwitchListTile>(
        // Localiza el SwitchListTile cuyo texto es Modo oscuro
        find.widgetWithText(SwitchListTile, 'Modo oscuro'),
      ); // Cierra la obtención de switchModoOscuro
      // Obtiene el widget SwitchListTile correspondiente a Sonido
      final SwitchListTile switchSonido = tester.widget<SwitchListTile>(
        // Localiza el SwitchListTile cuyo texto es Sonido
        find.widgetWithText(SwitchListTile, 'Sonido'),
      ); // Cierra la obtención de switchSonido
      // Verifica que el estado inicial de Notificaciones sea verdadero (true)
      expect(switchNotificaciones.value, isTrue);
      // Verifica que el estado inicial de Modo oscuro sea falso (false)
      expect(switchModoOscuro.value, isFalse);
      // Verifica que el estado inicial de Sonido sea verdadero (true)
      expect(switchSonido.value, isTrue);
      // Presiona la flecha de retroceso automática para regresar a AplicacionScreen
      await tester.pageBack();
      // Espera a que finalice la animación de regreso a la pantalla principal
      await tester.pumpAndSettle();
      // Comprueba que se haya regresado a AplicacionScreen mediante su título
      expect(find.text('APLICACION'), findsOneWidget);
      // Comprueba que el saludo personalizado siga mostrándose en la pantalla principal
      expect(find.text('Bienvenido, usuario'), findsOneWidget);
    }, // Cierra el cuerpo de la prueba 5
  ); // Cierra el bloque testWidgets de la prueba 5

  // Prueba 6: verifica el cambio independiente de cada interruptor en Configuración
  testWidgets(
    // Descripción legible de la prueba de interruptores independientes
    'Cambio independiente del estado de los interruptores',
    // Función asíncrona de prueba que recibe el controlador WidgetTester
    (WidgetTester tester) async {
      // Inicia sesión con las credenciales válidas para entrar a AplicacionScreen
      await iniciarSesionValida(tester);
      // Toca el ícono del menú hamburguesa para abrir el Drawer
      await tester.tap(find.byIcon(Icons.menu));
      // Espera a que finalice la animación de apertura del Drawer
      await tester.pumpAndSettle();
      // Toca la opción Configuración para navegar a ConfiguracionScreen
      await tester.tap(find.text('Configuración'));
      // Espera a que finalice la transición hacia ConfiguracionScreen
      await tester.pumpAndSettle();
      // Toca el interruptor de Notificaciones para cambiarlo de true a false
      await tester.tap(find.widgetWithText(SwitchListTile, 'Notificaciones'));
      // Espera a que setState reconstruya la interfaz tras el primer cambio
      await tester.pumpAndSettle();
      // Verifica que Notificaciones cambió a false sin alterar los demás controles
      expect(
        // Lee el valor actual del SwitchListTile de Notificaciones
        tester
            .widget<SwitchListTile>(
              find.widgetWithText(SwitchListTile, 'Notificaciones'),
            )
            .value,
        // Espera que el valor ahora sea false
        isFalse,
      ); // Cierra la verificación de Notificaciones en false
      // Verifica que Modo oscuro conserve su estado inicial false
      expect(
        // Lee el valor actual del SwitchListTile de Modo oscuro
        tester
            .widget<SwitchListTile>(
              find.widgetWithText(SwitchListTile, 'Modo oscuro'),
            )
            .value,
        // Espera que siga siendo false
        isFalse,
      ); // Cierra la verificación de Modo oscuro sin cambios
      // Verifica que Sonido conserve su estado inicial true
      expect(
        // Lee el valor actual del SwitchListTile de Sonido
        tester
            .widget<SwitchListTile>(
              find.widgetWithText(SwitchListTile, 'Sonido'),
            )
            .value,
        // Espera que siga siendo true
        isTrue,
      ); // Cierra la verificación de Sonido sin cambios
      // Toca el interruptor de Modo oscuro para cambiarlo de false a true
      await tester.tap(find.widgetWithText(SwitchListTile, 'Modo oscuro'));
      // Espera a que setState reconstruya la interfaz tras el segundo cambio
      await tester.pumpAndSettle();
      // Verifica que Modo oscuro cambió a true manteniendo los otros dos valores
      expect(
        // Lee el valor actual del SwitchListTile de Modo oscuro
        tester
            .widget<SwitchListTile>(
              find.widgetWithText(SwitchListTile, 'Modo oscuro'),
            )
            .value,
        // Espera que el valor ahora sea true
        isTrue,
      ); // Cierra la verificación de Modo oscuro en true
      // Verifica que Notificaciones permanezca en false
      expect(
        // Lee el valor actual del SwitchListTile de Notificaciones
        tester
            .widget<SwitchListTile>(
              find.widgetWithText(SwitchListTile, 'Notificaciones'),
            )
            .value,
        // Espera que siga en false
        isFalse,
      ); // Cierra la verificación de Notificaciones tras cambiar Modo oscuro
      // Toca el interruptor de Sonido para cambiarlo de true a false
      await tester.tap(find.widgetWithText(SwitchListTile, 'Sonido'));
      // Espera a que setState reconstruya la interfaz tras el tercer cambio
      await tester.pumpAndSettle();
      // Verifica que Sonido cambió a false
      expect(
        // Lee el valor actual del SwitchListTile de Sonido
        tester
            .widget<SwitchListTile>(
              find.widgetWithText(SwitchListTile, 'Sonido'),
            )
            .value,
        // Espera que el valor ahora sea false
        isFalse,
      ); // Cierra la verificación de Sonido en false
      // Verifica que Modo oscuro permanezca en true de forma independiente
      expect(
        // Lee el valor actual del SwitchListTile de Modo oscuro
        tester
            .widget<SwitchListTile>(
              find.widgetWithText(SwitchListTile, 'Modo oscuro'),
            )
            .value,
        // Espera que siga en true
        isTrue,
      ); // Cierra la verificación final de Modo oscuro
    }, // Cierra el cuerpo de la prueba 6
  ); // Cierra el bloque testWidgets de la prueba 6

  // Prueba 7: verifica el AlertDialog de cierre de sesión y que Cancelar conserva la sesión
  testWidgets(
    // Descripción legible de la prueba de diálogo y cancelación
    'Visualización de AlertDialog de cierre de sesión y botón Cancelar',
    // Función asíncrona de prueba que recibe el controlador WidgetTester
    (WidgetTester tester) async {
      // Inicia sesión con las credenciales válidas para entrar a AplicacionScreen
      await iniciarSesionValida(tester);
      // Toca el ícono del menú hamburguesa para desplegar el Drawer
      await tester.tap(find.byIcon(Icons.menu));
      // Espera a que termine la animación de apertura del Drawer
      await tester.pumpAndSettle();
      // Toca la opción Cerrar sesión dentro del menú lateral Drawer
      await tester.tap(find.text('Cerrar sesión'));
      // Espera a que se cierre el Drawer y se muestre el AlertDialog
      await tester.pumpAndSettle();
      // Comprueba que exista un widget AlertDialog visible en pantalla
      expect(find.byType(AlertDialog), findsOneWidget);
      // Comprueba que el AlertDialog muestre el título Cerrar sesión
      expect(
        // Busca el texto Cerrar sesión dentro del AlertDialog
        find.descendant(
          // Limita la búsqueda al AlertDialog activo
          of: find.byType(AlertDialog),
          // Busca el texto exacto del título
          matching: find.text('Cerrar sesión'),
        ), // Cierra el buscador find.descendant
        // Espera exactamente una coincidencia en el título del diálogo
        findsOneWidget,
      ); // Cierra la aserción del título del AlertDialog
      // Comprueba que se muestre el mensaje de confirmación solicitado
      expect(find.text('¿Deseas cerrar la sesión?'), findsOneWidget);
      // Comprueba que se muestre el botón Cancelar dentro del diálogo
      expect(find.widgetWithText(TextButton, 'Cancelar'), findsOneWidget);
      // Comprueba que se muestre el botón Salir dentro del diálogo
      expect(find.widgetWithText(ElevatedButton, 'Salir'), findsOneWidget);
      // Presiona el botón Cancelar para abortar el cierre de sesión
      await tester.tap(find.widgetWithText(TextButton, 'Cancelar'));
      // Espera a que se cierre el AlertDialog
      await tester.pumpAndSettle();
      // Comprueba que el AlertDialog ya no esté visible
      expect(find.byType(AlertDialog), findsNothing);
      // Comprueba que el usuario permanezca en AplicacionScreen
      expect(find.text('APLICACION'), findsOneWidget);
      // Comprueba que se conserve el usuario de la sesión activa
      expect(find.text('Bienvenido, usuario'), findsOneWidget);
    }, // Cierra el cuerpo de la prueba 7
  ); // Cierra el bloque testWidgets de la prueba 7

  // Prueba 8: verifica Salir al Login vacío, bloqueo de retroceso y reingreso
  testWidgets(
    // Descripción legible de la prueba completa de cierre de sesión y reingreso
    'Cerrar sesión con Salir, campos vacíos, sin retroceso y nuevo login',
    // Función asíncrona de prueba que recibe el controlador WidgetTester
    (WidgetTester tester) async {
      // Inicia sesión con las credenciales válidas para entrar a AplicacionScreen
      await iniciarSesionValida(tester);
      // Toca el ícono del menú hamburguesa para desplegar el Drawer
      await tester.tap(find.byIcon(Icons.menu));
      // Espera a que termine la animación de apertura del Drawer
      await tester.pumpAndSettle();
      // Toca la opción Cerrar sesión dentro del menú lateral Drawer
      await tester.tap(find.text('Cerrar sesión'));
      // Espera a que se muestre el AlertDialog de confirmación
      await tester.pumpAndSettle();
      // Presiona el botón Salir para confirmar el cierre de sesión
      await tester.tap(find.widgetWithText(ElevatedButton, 'Salir'));
      // Espera a que se cierre el diálogo y se reemplace la pila de navegación
      await tester.pumpAndSettle();
      // Comprueba que se haya regresado a la pantalla LoginScreen
      expect(find.text('LOGIN'), findsOneWidget);
      // Comprueba que AplicacionScreen ya no exista en el árbol de widgets
      expect(find.text('APLICACION'), findsNothing);
      // Obtiene el campo de texto de Usuario en la nueva instancia de LoginScreen
      final TextField campoUsuario = tester.widget<TextField>(
        // Localiza el primer TextField correspondiente al usuario
        find.byType(TextField).at(0),
      ); // Cierra la obtención de campoUsuario
      // Obtiene el campo de texto de Contraseña en la nueva instancia de LoginScreen
      final TextField campoContrasena = tester.widget<TextField>(
        // Localiza el segundo TextField correspondiente a la contraseña
        find.byType(TextField).at(1),
      ); // Cierra la obtención de campoContrasena
      // Verifica que el campo de usuario esté completamente vacío tras cerrar sesión
      expect(campoUsuario.controller?.text, isEmpty);
      // Verifica que el campo de contraseña esté completamente vacío tras cerrar sesión
      expect(campoContrasena.controller?.text, isEmpty);
      // Obtiene el contexto del Scaffold de LoginScreen para consultar la pila de rutas
      final BuildContext loginContext = tester.element(find.byType(Scaffold));
      // Verifica que Navigator no permita retroceder porque las rutas previas se eliminaron
      expect(Navigator.of(loginContext).canPop(), isFalse);
      // Simula la pulsación del botón de retroceso del sistema Android
      await tester.binding.handlePopRoute();
      // Espera a que se procese cualquier posible transición de retroceso
      await tester.pumpAndSettle();
      // Comprueba que siga visible LoginScreen y no se haya recuperado la sesión previa
      expect(find.text('LOGIN'), findsOneWidget);
      // Comprueba que no sea posible volver al saludo ni a AplicacionScreen
      expect(find.text('Bienvenido, usuario'), findsNothing);
      // Ingresa nuevamente el usuario válido en el primer campo del formulario
      await tester.enterText(find.byType(TextField).at(0), 'usuario');
      // Ingresa nuevamente la contraseña válida en el segundo campo del formulario
      await tester.enterText(find.byType(TextField).at(1), '1234');
      // Presiona el botón Ingresar para volver a iniciar sesión
      await tester.tap(find.widgetWithText(ElevatedButton, 'Ingresar'));
      // Espera a que finalice la animación de navegación hacia AplicacionScreen
      await tester.pumpAndSettle();
      // Comprueba que se haya iniciado sesión nuevamente en AplicacionScreen
      expect(find.text('APLICACION'), findsOneWidget);
      // Comprueba que vuelva a mostrarse el saludo personalizado del usuario
      expect(find.text('Bienvenido, usuario'), findsOneWidget);
    }, // Cierra el cuerpo de la prueba 8
  ); // Cierra el bloque testWidgets de la prueba 8
} // Cierra la función principal main de pruebas
