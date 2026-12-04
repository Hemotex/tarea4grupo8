# Taller 8 – Semana 8 | Grupo 8

## Información Académica

| Campo | Detalle |
|---|---|
| **Institución** | Universidad Agraria del Ecuador |
| **Carrera** | Ciencias de la Computación – Modalidad en Línea |
| **Asignatura** | Lenguaje de Programación 5 |
| **Curso** | Sexto semestre |
| **Docente** | Ing. Bryan Vélez MSc. |
| **Grupo** | 8 |
| **Nombre interno del proyecto** | `taller7seman7grupo8` |

---

## Descripción del Proyecto

Aplicación móvil desarrollada en **Flutter** con estética **Material Design (tema azul)** que da continuidad al trabajo realizado en la semana anterior. El sistema parte de una pantalla de inicio de sesión (`LoginScreen`), valida las credenciales ingresadas, transfiere el nombre del usuario autenticado hacia la pantalla principal (`AplicacionScreen`) y permite navegar desde un menú lateral (`Drawer`) hacia las pantallas **Inicio** (`InicioScreen`) y **Perfil** (`PerfilScreen`), manteniendo la consistencia visual y el flujo de retroceso entre vistas.

---

## Objetivo del Taller

Implementar la navegación entre múltiples pantallas en Flutter mediante `Navigator.push`, `Navigator.pop` y `MaterialPageRoute`, integrando un menú lateral (`Drawer`) y el paso de parámetros (`usuario`) entre widgets sin estado (`StatelessWidget`) y con estado (`StatefulWidget`), garantizando la calidad del código mediante análisis estático y pruebas de widgets.

---

## Funcionalidades Implementadas

| Funcionalidad | Descripción |
|---|---|
| **Login con validación de credenciales** | Formulario en `LoginScreen` con campos `Usuario` y `Contraseña` (oculta mediante `obscureText: true`). Valida las credenciales definidas y muestra un `SnackBar` de error en caso de datos incorrectos. |
| **Menú lateral (`Drawer`)** | Menú desplegable en `AplicacionScreen` con cabecera azul (`USUARIO Grupo #8`) y cuatro opciones: *Inicio*, *Perfil*, *Configuración* y *Cerrar sesión*. |
| **Navegación a Inicio y Perfil** | Al seleccionar **Inicio** o **Perfil**, se cierra el `Drawer` con `Navigator.pop(context)` y se navega mediante `Navigator.push` + `MaterialPageRoute` a `InicioScreen` o `PerfilScreen`, conservando la flecha de retroceso automática en el `AppBar`. |
| **Paso de datos entre pantallas** | El nombre del usuario capturado en `usuarioController.text` se envía desde `LoginScreen` hacia `AplicacionScreen(usuario: ...)` y, posteriormente, hacia `PerfilScreen(usuario: usuario)`. |
| **Saludo personalizado** | La pantalla principal `AplicacionScreen` muestra en su cuerpo el mensaje personalizado `Bienvenido, $usuario`, y `PerfilScreen` muestra `Datos del usuario` junto con `Usuario: $usuario`. |

---

## Estructura de los Archivos Principales del Proyecto

```text
taller8semana8grupo8/
├── lib/
│   ├── main.dart                  # Punto de entrada de la app, ThemeData azul y ruta inicial (LoginScreen)
│   └── diseno/
│       ├── login.dart             # Pantalla de inicio de sesión y validación de credenciales
│       ├── aplicacion.dart        # Pantalla principal con saludo personalizado y menú lateral Drawer
│       ├── inicio.dart            # Pantalla InicioScreen (StatelessWidget) con Scaffold y AppBar propios
│       └── perfil.dart            # Pantalla PerfilScreen (StatelessWidget) que recibe y muestra al usuario
├── test/
│   └── widget_test.dart           # Pruebas de widgets para Login, saludo, Inicio y Perfil
├── analysis_options.yaml          # Reglas de análisis estático basadas en flutter_lints
├── pubspec.yaml                   # Configuración del paquete y dependencias del proyecto
└── README.md                      # Documentación del proyecto
```

---

## Tecnologías Utilizadas

- **Flutter** (framework de interfaz de usuario multiplataforma con Material Design)
- **Dart** (SDK `^3.13.5`)
- **Android Studio** (entorno de desarrollo integrado y ejecución en emulador Android)

---

## Instalación y Ejecución

1. Clonar o abrir el proyecto en Android Studio (`D:\FlutterProjects\taller8semana8grupo8`).
2. Instalar las dependencias declaradas en `pubspec.yaml`:

```bash
flutter pub get
```

3. Ejecutar la aplicación en un emulador Android o dispositivo conectado:

```bash
flutter run
```

4. Opcionalmente, ejecutar el análisis estático y las pruebas automatizadas:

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

## Resultados de las Verificaciones

| Verificación | Resultado |
|---|---|
| `flutter analyze` | Sin problemas detectados (`No issues found!`). |
| `flutter test` | **4 pruebas aprobadas** (`All tests passed!`): visualización de Login, inicio de sesión válido con saludo personalizado, navegación a Inicio con regreso y navegación a Perfil mostrando el usuario. |
| **Emulador Android** | Funcionamiento comprobado en emulador Android (validación de Login, menú `Drawer`, navegación a Inicio y Perfil, retroceso y paso de datos). |

---

## Funcionalidades Pendientes para la Tarea 4

Las siguientes opciones permanecen visibles en el menú lateral (`Drawer`) de `AplicacionScreen` sin lógica implementada, reservadas para su desarrollo en la **Tarea 4**:

- **Configuración**: opción visible en el `Drawer` con `onTap` pendiente de implementación.
- **Cerrar sesión**: opción visible en el `Drawer` con `onTap` pendiente de implementación.
