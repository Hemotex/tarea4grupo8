# Tarea 4 – Menú Drawer completo | Grupo 8

## Información Académica

| Campo | Detalle |
|---|---|
| **Institución** | Universidad Agraria del Ecuador |
| **Carrera** | Ciencias de la Computación – Modalidad en Línea |
| **Materia** | Lenguaje de Programación 5 |
| **Curso** | Sexto semestre |
| **Docente** | Ing. Bryan Vélez MSc. |
| **Grupo** | 8 |
| **Nombre interno del proyecto** | `taller7seman7grupo8` |

---

## Descripción del Proyecto

Aplicación móvil desarrollada en **Flutter** con estética **Material Design (tema azul)** que constituye la **continuación del Taller 8**. Partiendo de la estructura funcional de inicio de sesión (`LoginScreen`), menú lateral (`Drawer`), pantalla principal (`AplicacionScreen`), **Inicio** (`InicioScreen`) y **Perfil** (`PerfilScreen`) con paso de datos del usuario, esta entrega completa las dos opciones restantes del menú lateral: la pantalla interactiva de **Configuración** (`ConfiguracionScreen`) y el flujo seguro de **Cerrar sesión** con confirmación modal y limpieza del historial de rutas.

---

## Objetivo de la Tarea 4

Completar la implementación funcional del menú lateral (`Drawer`) en Flutter mediante la creación de una pantalla con estado local (`ConfiguracionScreen`) que gestione controles `SwitchListTile` con `setState`, y la programación del cierre de sesión mediante un cuadro de confirmación `AlertDialog` junto con `Navigator.pushAndRemoveUntil` para impedir el retorno a la sesión anterior, validando todo el comportamiento mediante análisis estático y pruebas automatizadas de widgets.

---

## Funcionalidades Implementadas

| Funcionalidad | Descripción |
|---|---|
| **Login con validación de credenciales** | Formulario en `LoginScreen` con campos `Usuario` y `Contraseña` (oculta con `obscureText: true`). Valida las credenciales establecidas y muestra un `SnackBar` ante datos incorrectos. |
| **Menú lateral (`Drawer`) con cuatro opciones funcionales** | Menú desplegable en `AplicacionScreen` con cabecera azul (`USUARIO Grupo #8`) y las cuatro opciones operativas: *Inicio*, *Perfil*, *Configuración* y *Cerrar sesión*. |
| **Navegación a Inicio y Perfil** | Al seleccionar **Inicio** o **Perfil**, se cierra el `Drawer` con `Navigator.pop(context)` y se navega mediante `Navigator.push` con `MaterialPageRoute` hacia `InicioScreen` o `PerfilScreen`, manteniendo la flecha de retroceso automática. |
| **Paso de datos entre pantallas** | El nombre del usuario capturado en `LoginScreen` se transfiere como parámetro hacia `AplicacionScreen(usuario: ...)` y, posteriormente, hacia `PerfilScreen(usuario: usuario)`. |
| **Saludo personalizado** | `AplicacionScreen` muestra el mensaje `Bienvenido, $usuario` y `PerfilScreen` presenta el encabezado `Datos del usuario` junto con `Usuario: $usuario`. |
| **Pantalla Configuración con tres controles `SwitchListTile`** | `ConfiguracionScreen` (`StatefulWidget`) incluye un `AppBar` azul con flecha de retroceso, el ícono `Icons.settings`, el texto `"Configuración"` y tres interruptores: **Notificaciones** (`true`), **Modo oscuro** (`false`) y **Sonido** (`true`), actualizados individualmente con `setState`. |
| **Cierre de sesión mediante `AlertDialog`** | Al elegir **Cerrar sesión**, se cierra el `Drawer` y se despliega un `AlertDialog` con título `"Cerrar sesión"`, mensaje `"¿Deseas cerrar la sesión?"` y los botones **Cancelar** (cierra el diálogo conservando la sesión) y **Salir** (confirma el cierre). |
| **Eliminación del historial de navegación** | Al confirmar **Salir**, se verifica `context.mounted` y se ejecuta `Navigator.pushAndRemoveUntil` hacia una nueva instancia de `LoginScreen` con el predicado `(route) => false`, limpiando la pila para impedir volver atrás. |

> **Nota sobre los interruptores de Configuración:** Los controles `SwitchListTile` de `ConfiguracionScreen` (*Notificaciones*, *Modo oscuro* y *Sonido*) son de carácter **demostrativo** y manejan únicamente **estado local** dentro del widget (`_ConfiguracionScreenState`), sin almacenamiento persistente ni cambios globales sobre el tema de la aplicación, notificaciones reales o reproducción de audio.

---

## Conceptos de Flutter Aplicados

| Concepto | Aplicación en el proyecto |
|---|---|
| **`StatelessWidget`** | Utilizado en `MyApp`, `AplicacionScreen`, `InicioScreen` y `PerfilScreen` para vistas cuya configuración depende de propiedades inmutables. |
| **`StatefulWidget`** | Utilizado en `LoginScreen` (controladores de texto) y `ConfiguracionScreen` (estado booleano local de los interruptores). |
| **`setState`** | Empleado dentro de `onChanged` en cada `SwitchListTile` de `ConfiguracionScreen` para actualizar de forma independiente el estado y redibujar la interfaz. |
| **`SwitchListTile`** | Control visual utilizado para representar las opciones *Notificaciones*, *Modo oscuro* y *Sonido* en `ConfiguracionScreen`. |
| **`Navigator.push`** | Permite apilar las rutas hacia `AplicacionScreen`, `InicioScreen`, `PerfilScreen` y `ConfiguracionScreen`, habilitando el regreso con la flecha atrás. |
| **`Navigator.pop`** | Utilizado para cerrar el menú lateral `Drawer` antes de navegar o abrir el diálogo, y para cerrar el `AlertDialog` devolviendo el resultado seleccionado. |
| **`Navigator.pushAndRemoveUntil`** | Empleado al confirmar **Salir** con el predicado `(route) => false` para reemplazar toda la pila de navegación por una nueva instancia limpia de `LoginScreen`. |
| **`AlertDialog`** | Diálogo modal de confirmación desplegado con `showDialog<bool>` antes de cerrar la sesión activa. |
| **Paso de parámetros entre pantallas** | Transferencia del argumento `usuario` por constructor desde `LoginScreen` hasta `AplicacionScreen` y `PerfilScreen`. |

---

## Estructura de los Archivos Principales del Proyecto

```text
tarea4grupo8/
├── lib/
│   ├── main.dart                  # Punto de entrada, ThemeData azul (Material 2) y ruta inicial (LoginScreen)
│   └── diseno/
│       ├── login.dart             # Pantalla LoginScreen (StatefulWidget) con validación de credenciales
│       ├── aplicacion.dart        # Pantalla principal con saludo, Drawer completo y AlertDialog de cierre de sesión
│       ├── inicio.dart            # Pantalla InicioScreen (StatelessWidget) con Scaffold, AppBar e ícono azul
│       ├── perfil.dart            # Pantalla PerfilScreen (StatelessWidget) que recibe y muestra al usuario
│       └── configuracion.dart     # Pantalla ConfiguracionScreen (StatefulWidget) con tres SwitchListTile locales
├── test/
│   └── widget_test.dart           # 8 pruebas de widgets (Login, Inicio, Perfil, Configuración y Cerrar sesión)
├── analysis_options.yaml          # Reglas de análisis estático basadas en flutter_lints
├── pubspec.yaml                   # Configuración del paquete (taller7seman7grupo8) y dependencias
└── README.md                      # Documentación académica del proyecto
```

---

## Tecnologías Utilizadas

- **Flutter** (framework de desarrollo multiplataforma con Material Design)
- **Dart** (SDK `^3.13.5`)
- **flutter_test** (framework de pruebas automatizadas de widgets)
- **Android Studio** y **Emulador Android (`S25Ultra`)**

---

## Instalación y Ejecución

1. Abrir el proyecto en Android Studio desde la carpeta `D:\FlutterProjects\tarea4grupo8`.
2. Descargar las dependencias declaradas en `pubspec.yaml`:

```bash
flutter pub get
```

3. Ejecutar la aplicación en el emulador Android o dispositivo conectado:

```bash
flutter run
```

4. Ejecutar el análisis estático y la suite de pruebas automatizadas:

```bash
flutter analyze
flutter test
```

---

## Credenciales de Demostración

| Campo | Valor |
|---|---|
| **Usuario** | `usuario` |
| **Contraseña** | `1234` |

---

## Resultados Finales

| Verificación | Resultado |
|---|---|
| **`flutter analyze`** | `No issues found!` (sin errores ni advertencias en el proyecto). |
| **`flutter test`** | **8 de 8 pruebas aprobadas** (`All tests passed!`): 4 pruebas base del Taller 8 y 4 pruebas nuevas para Configuración, interruptores independientes, diálogo de cierre de sesión, limpieza del historial y nuevo inicio de sesión. |
| **Emulador Android (`S25Ultra`)** | Funcionamiento comprobado de extremo a extremo: inicio de sesión, navegación por las cuatro opciones del `Drawer`, manejo independiente de interruptores, confirmación/cancelación de salida y bloqueo de retorno tras cerrar sesión. |
| **Documentación del código** | Todo el código fuente en `lib/` y las pruebas en `test/widget_test.dart` se encuentran comentados línea por línea en español. |

---

## Conclusión

El desarrollo de la Tarea 4 permitió consolidar el manejo de navegación declarativa e imperativa en Flutter mediante `Drawer`, `Navigator.push`, `Navigator.pop` y `Navigator.pushAndRemoveUntil`, diferenciando el uso de `StatelessWidget` y `StatefulWidget` con `setState` para la gestión de estado local, así como el manejo seguro de `BuildContext` en diálogos asíncronos y la validación integral del comportamiento mediante pruebas automatizadas de widgets.
