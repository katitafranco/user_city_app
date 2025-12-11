# User City App - Template Flutter con GetX

Una plantilla completa de Flutter que implementa gestión de usuarios y ciudades usando **GetX** como gestor de estado y dependencias, y **Dio** para llamadas HTTP a un backend real.

## 📋 Características

- ✅ Gestión de estado reactivo con GetX
- ✅ Navegación con rutas nombradas
- ✅ Inyección de dependencias automática
- ✅ Llamadas HTTP con Dio (GET, POST, PUT, DELETE)
- ✅ Validaciones de email y contraseña
- ✅ Widgets reutilizables personalizados
- ✅ Tema personalizable (Light/Dark)
- ✅ CRUD completo de Usuarios y Ciudades
- ✅ Autenticación con Login y Registro
- ✅ Manejo centralizado de errores

## 🗂️ Estructura de Carpetas

```
lib/
├── app/
│   ├── config/          # Configuración de temas, colores, paddings
│   │   └── app_theme.dart
│   ├── data/            # Providers, repositorios, modelos
│   │   ├── providers/
│   │   │   └── api_provider.dart
│   │   ├── repositories/
│   │   │   ├── login_repository.dart
│   │   │   ├── user_repository.dart
│   │   │   └── city_repository.dart
│   │   └── models/
│   ├── routes/          # Configuración de rutas
│   │   └── app_routes.dart
│   └── widgets/         # Widgets reutilizables
│       ├── custom_input.dart
│       └── custom_button.dart
├── modules/
│   ├── auth/            # Autenticación (Login/Registro)
│   │   ├── bindings/
│   │   │   └── app_binding.dart
│   │   ├── controllers/
│   │   │   ├── login_controller.dart
│   │   │   └── register_controller.dart
│   │   ├── models/
│   │   │   └── auth_models.dart
│   │   └── pages/
│   │       ├── login_page.dart
│   │       └── register_page.dart
│   ├── users/           # Gestión de Usuarios
│   │   ├── controllers/
│   │   │   └── user_controller.dart
│   │   ├── models/
│   │   │   └── user_models.dart
│   │   └── pages/
│   │       ├── user_list_page.dart
│   │       └── user_form_page.dart
│   └── cities/          # Gestión de Ciudades
│       ├── controllers/
│       │   └── city_controller.dart
│       ├── models/
│       │   └── city_models.dart
│       └── pages/
│           ├── city_list_page.dart
│           └── city_form_page.dart
└── main.dart
```

## 🚀 Inicio Rápido

### 1. Configurar la URL de la API

Abre el archivo `lib/app/data/providers/api_provider.dart` y cambia:

```dart
static const String baseUrlApi = "TU_API_AQUI";
```

Por tu URL real de API:

```dart
static const String baseUrlApi = "https://api.tuapp.com";
```

### 2. Instalar Dependencias

```bash
flutter pub get
```

### 3. Ejecutar la Aplicación

```bash
flutter run
```

## 📱 Rutas Disponibles

| Ruta | Descripción |
|------|-------------|
| `/login` | Página de inicio de sesión |
| `/register` | Página de registro |
| `/users` | Listado de usuarios |
| `/users/form` | Formulario crear/editar usuario |
| `/cities` | Listado de ciudades |
| `/cities/form` | Formulario crear/editar ciudad |

## 🔐 Endpoints Esperados

La API debe tener los siguientes endpoints:

### Autenticación
```
POST /login
POST /register
```

### Usuarios
```
GET /users
GET /users/{id}
POST /users
PUT /users/{id}
DELETE /users/{id}
```

### Ciudades
```
GET /cities
GET /cities/{id}
POST /cities
PUT /cities/{id}
DELETE /cities/{id}
```

## 📦 Dependencias Principales

- **get**: ^4.6.6 - State management y navegación
- **dio**: ^5.6.0 - Cliente HTTP
- **intl**: ^0.20.1 - Internacionalización y validación

## 🎨 Personalización del Tema

El tema está centralizado en `lib/app/config/app_theme.dart`. Puedes personalizarlo modificando:

- **AppColors**: Colores de la aplicación
- **AppPadding**: Espacios y márgenes
- **AppRadius**: Radios de bordes
- **FontSizes**: Tamaños de fuentes
- **AppTheme**: Tema general (light/dark)

## 🔄 Flujo de Autenticación

1. El usuario inicia en **LoginPage**
2. Puede cambiar a **RegisterPage** para crear cuenta
3. Después del login, obtiene un token (configurable)
4. El token se envía en los headers de las peticiones
5. Navega a las secciones de Usuarios y Ciudades

## 💾 Cómo Usar los Controladores

### LoginController
```dart
final controller = Get.find<LoginController>();
controller.email.value = 'user@example.com';
controller.password.value = 'password123';
await controller.login();
```

### UserController
```dart
final controller = Get.find<UserController>();
await controller.getAllUsers();
await controller.createUser(
  email: 'user@example.com',
  password: 'password123',
  name: 'John Doe',
  cityId: 1,
);
await controller.deleteUser(1);
```

### CityController
```dart
final controller = Get.find<CityController>();
await controller.getAllCities();
await controller.createCity(
  name: 'Nueva York',
  description: 'Una ciudad increíble',
);
```

## 🛠️ Widgets Personalizados

### CustomInput
Campo de texto reutilizable con validación

```dart
CustomInput(
  label: 'Email',
  hint: 'ejemplo@correo.com',
  controller: emailController,
  keyboardType: TextInputType.emailAddress,
  prefixIcon: Icons.email,
  isPassword: false,
  validator: (value) {
    if (value!.isEmpty) return 'Campo requerido';
    return null;
  },
)
```

### CustomButton
Botón personalizado con estados de carga

```dart
CustomButton(
  text: 'Enviar',
  onPressed: () => controller.submit(),
  isLoading: controller.isLoading.value,
  backgroundColor: AppColors.primary,
  textColor: Colors.white,
)
```

## 📡 Manejo de Errores

Los errores se manejan automáticamente en los controladores y se muestran como snackbars:

```dart
Get.snackbar('Error', 'Mensaje de error');
Get.snackbar('Éxito', 'Operación completada');
```

## 🔐 Validaciones Incluidas

- ✅ Email válido (regex)
- ✅ Contraseña sin espacios ni emojis
- ✅ Campos obligatorios
- ✅ Coincidencia de contraseñas
- ✅ Nombre de ciudad obligatorio

## 🎯 Próximos Pasos

1. Implementar tu API con los endpoints especificados
2. Configurar la URL de la API en `api_provider.dart`
3. Personalizar los colores y tema en `app_theme.dart`
4. Agregar más validaciones según tus necesidades
5. Implementar almacenamiento local con `shared_preferences` (opcional)
6. Agregar interceptores para el token de autorización

## 📝 Notas Importantes

- El token JWT se debe configurar en el header `Authorization: Bearer {token}`
- La eliminación de usuarios y ciudades es **lógica** (soft delete)
- Los controladores usan `fenix: true` para reutilizarse entre rutas
- Todos los widgets son `StatelessWidget` para máxima eficiencia
- Las validaciones son reactivas con `Obx()`

## 🤝 Contribuciones

Esta es una plantilla lista para personalizar según tus necesidades. Siéntete libre de:

- Agregar más validaciones
- Expandir los modelos
- Crear más módulos
- Implementar caché local
- Agregar pruebas unitarias

## 📄 Licencia

Esta plantilla es de código abierto y libre de usar en tus proyectos.

---

**Creado con ❤️ para facilitar el desarrollo de apps Flutter con GetX**
