# ⚡ GUÍA RÁPIDA - USER_CITY_APP

## 🚀 Inicio en 3 pasos

### 1️⃣ Cambiar URL de API
```dart
// lib/app/data/providers/api_provider.dart (línea 8)
static const String baseUrlApi = "https://tu-api.com";
```

### 2️⃣ Instalar dependencias
```bash
flutter pub get
```

### 3️⃣ Ejecutar
```bash
flutter run
```

---

## 📱 Estructura Rápida

```
app/
  └── config/      # Temas y colores
  └── data/        # API, Repositories, Modelos
  └── routes/      # Rutas
  └── widgets/     # Widgets reutilizables

modules/
  └── auth/        # Login/Registro
  └── users/       # CRUD Usuarios
  └── cities/      # CRUD Ciudades
```

---

## 🎨 Personalización Rápida

### Cambiar Color Principal
```dart
// lib/app/config/app_theme.dart
static const Color primary = Color(0xFF6200EE); // ← Cambiar aquí
```

### Cambiar Colores
- **Primario**: AppColors.primary
- **Texto**: AppColors.textPrimary
- **Fondo**: AppColors.background
- **Error**: AppColors.error

---

## 📡 API Endpoints Necesarios

```
POST   /login
POST   /register
GET    /users
POST   /users
PUT    /users/{id}
DELETE /users/{id}
GET    /cities
POST   /cities
PUT    /cities/{id}
DELETE /cities/{id}
```

---

## 🔐 Usar Token JWT

```dart
// Después de login exitoso
final apiProvider = Get.find<ApiProvider>();
apiProvider.setAuthToken(loginResponse.token);
// El token se envía automáticamente en Authorization header
```

---

## 📲 Rutas Disponibles

| URL | Página |
|-----|--------|
| `/login` | Login |
| `/register` | Registro |
| `/users` | Listado usuarios |
| `/users/form` | Formulario usuario |
| `/cities` | Listado ciudades |
| `/cities/form` | Formulario ciudad |

---

## 🎯 Usar Controladores

```dart
// Obtener controlador
final controller = Get.find<LoginController>();

// Usar variables reactivas
controller.email.value = "user@example.com";
controller.password.value = "password123";

// Llamar métodos
await controller.login();

// Escuchar cambios (en widgets)
Obx(() => Text(controller.email.value))
```

---

## ✨ Widgets Listos

### CustomInput
```dart
CustomInput(
  label: 'Email',
  hint: 'example@email.com',
  controller: controller,
  isPassword: false,
  prefixIcon: Icons.email,
)
```

### CustomButton
```dart
CustomButton(
  text: 'Enviar',
  onPressed: () => controller.submit(),
  isLoading: controller.isLoading.value,
)
```

---

## 🔍 Debugging

### Ver peticiones HTTP
Descomenta en `ApiProvider`:
```dart
_dio.interceptors.add(LogInterceptor(
  requestBody: true,
  responseBody: true,
));
```

### Ver errores
```dart
Get.snackbar('Error', 'Mensaje de error');
```

---

## ✅ Validaciones Incluidas

- ✅ Email válido (regex)
- ✅ Contraseña sin espacios/emojis
- ✅ Campos obligatorios
- ✅ Confirmación de contraseña
- ✅ Nombre de ciudad obligatorio

---

## 📚 Documentación Completa

- **TEMPLATE_README.md** - Guía principal completa
- **API_INTEGRATION_GUIDE.md** - Ejemplos de endpoints
- **USAGE_EXAMPLES.dart** - 10 ejemplos prácticos
- **CHECKLIST.md** - Verificación de implementación

---

## 🆘 Problemas Comunes

### ❌ "No tengo conexión"
- Verifica URL en `api_provider.dart`
- Comprueba que el servidor está corriendo

### ❌ "Token inválido"
- Usa `Get.find<ApiProvider>().setAuthToken(token)`
- Verifica formato: `Bearer {token}`

### ❌ "CORS error"
- Configura CORS en tu backend

---

## 🎯 Flujo Típico

1. Usuario abre app → **LoginPage** (/login)
2. Ingresa credenciales → **LoginController.login()**
3. Si éxito → token guardado y navega a **UserListPage** (/users)
4. En UserListPage → **UserController.getAllUsers()**
5. Usuario hace CRUD → método en **UserController**
6. **UserRepository** comunica con **ApiProvider**
7. **ApiProvider** hace petición HTTP
8. Resultado se muestra con snackbar

---

## 🚀 Pasos Siguientes

1. ✅ Implementa tu backend
2. ✅ Cambia URL de API
3. ✅ Personaliza colores
4. ✅ Prueba login/registro
5. ✅ Prueba CRUD
6. ✅ Agrega más validaciones si necesitas
7. ✅ Deploy a producción

---

## 📞 Ayuda Rápida

**¿Cómo agregar un nuevo campo a usuario?**
1. Actualiza `User` model en `user_models.dart`
2. Actualiza `UserRequest` si es necesario
3. Actualiza form en `user_form_page.dart`

**¿Cómo cambiar un color?**
1. Abre `app_theme.dart`
2. Modifica `AppColors.{nombre}`

**¿Cómo crear una nueva página?**
1. Crea archivo en `pages/`
2. Agrega ruta en `app_routes.dart`
3. Usa `Get.toNamed('/ruta')`

---

⚡ **¡Listo para usar!** Consulta TEMPLATE_README.md para más detalles.
