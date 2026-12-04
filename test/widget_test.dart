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
} // Cierra la función principal main de pruebas
