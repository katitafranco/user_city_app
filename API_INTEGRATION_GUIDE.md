# Guía de Integración con API Real

Este documento proporciona ejemplos de cómo integrar esta plantilla con tu API backend.

## 📡 Ejemplo de Endpoint API

### 1. Endpoint de Login

**Ruta**: `POST /login`

**Request**:
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

**Response (200)**:
```json
{
  "id": 1,
  "email": "user@example.com",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "message": "Login successful"
}
```

**Response (400/401)**:
```json
{
  "message": "Credenciales inválidas",
  "error": "invalid_credentials"
}
```

### 2. Endpoints de Usuarios

**GET /users** - Obtener todos los usuarios
```json
{
  "data": [
    {
      "id": 1,
      "email": "user1@example.com",
      "name": "User One",
      "city_id": 1,
      "is_active": true,
      "created_at": "2024-01-01T10:00:00Z"
    }
  ]
}
```

**GET /users/{id}** - Obtener usuario por ID
```json
{
  "id": 1,
  "email": "user1@example.com",
  "name": "User One",
  "city_id": 1,
  "is_active": true,
  "created_at": "2024-01-01T10:00:00Z"
}
```

**POST /users** - Crear usuario

**Request**:
```json
{
  "email": "newuser@example.com",
  "password": "password123",
  "name": "New User",
  "city_id": 1
}
```

**Response (201)**:
```json
{
  "id": 2,
  "email": "newuser@example.com",
  "name": "New User",
  "city_id": 1,
  "is_active": true,
  "created_at": "2024-01-15T14:30:00Z"
}
```

**PUT /users/{id}** - Actualizar usuario

**Request**:
```json
{
  "email": "updated@example.com",
  "name": "Updated Name",
  "city_id": 2
}
```

**Response (200)**:
```json
{
  "id": 1,
  "email": "updated@example.com",
  "name": "Updated Name",
  "city_id": 2,
  "is_active": true
}
```

**DELETE /users/{id}** - Eliminar usuario (soft delete)

**Response (200)**:
```json
{
  "message": "Usuario eliminado correctamente"
}
```

### 3. Endpoints de Ciudades

**GET /cities** - Obtener todas las ciudades
```json
{
  "data": [
    {
      "id": 1,
      "name": "Nueva York",
      "description": "La ciudad que nunca duerme",
      "is_active": true,
      "created_at": "2024-01-01T10:00:00Z"
    }
  ]
}
```

**POST /cities** - Crear ciudad

**Request**:
```json
{
  "name": "Los Angeles",
  "description": "La ciudad de los ángeles"
}
```

**Response (201)**:
```json
{
  "id": 2,
  "name": "Los Angeles",
  "description": "La ciudad de los ángeles",
  "is_active": true,
  "created_at": "2024-01-15T14:30:00Z"
}
```

## 🔐 Autenticación con Token

Una vez obtenido el token del login, debes configurarlo en el ApiProvider:

```dart
// Después del login exitoso
final loginController = Get.find<LoginController>();
final apiProvider = Get.find<ApiProvider>();

if (loginController.loginResponse.value?.token != null) {
  apiProvider.setAuthToken(loginController.loginResponse.value!.token!);
}
```

El token se enviará automáticamente en el header `Authorization`:
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

## 📝 Códigos de Estado HTTP Esperados

| Código | Significado |
|--------|------------|
| 200 | OK - Solicitud exitosa |
| 201 | Created - Recurso creado exitosamente |
| 400 | Bad Request - Error en los datos enviados |
| 401 | Unauthorized - No autenticado o token inválido |
| 403 | Forbidden - No tiene permisos |
| 404 | Not Found - Recurso no encontrado |
| 500 | Internal Server Error - Error en el servidor |

## 🧪 Prueba de Integración

### 1. Cambiar la URL de la API

Edita `lib/app/data/providers/api_provider.dart`:

```dart
static const String baseUrlApi = "https://tu-api.com/api";
```

### 2. Ejecutar la Aplicación

```bash
flutter run
```

### 3. Probar Login

1. Ve a la pantalla de Login
2. Ingresa credenciales válidas
3. Verifica que el token se obtiene correctamente
4. Navega a Usuarios/Ciudades

## 🔧 Configuraciones Avanzadas

### Agregar Token a Todas las Peticiones

En `LoginController` después del login:

```dart
if (result['statusCode'] == 200) {
  final token = result['data'].token;
  Get.find<ApiProvider>().setAuthToken(token);
  // Navegar
}
```

### Manejo de Token Expirado

Agregar un interceptor en `ApiProvider`:

```dart
_dio.interceptors.add(
  InterceptorsWrapper(
    onResponse: (response, handler) {
      if (response.statusCode == 401) {
        // Token expirado, navegar a login
        Get.offAllNamed('/login');
      }
      return handler.next(response);
    },
  ),
);
```

### Caché de Datos

Usar `shared_preferences` para guardar usuarios/ciudades localmente:

```dart
import 'package:shared_preferences/shared_preferences.dart';

// Guardar lista de usuarios
final prefs = await SharedPreferences.getInstance();
await prefs.setString('users', jsonEncode(users));

// Cargar lista de usuarios
final usersJson = prefs.getString('users');
final users = jsonDecode(usersJson);
```

## 🐛 Debugging

### Ver Peticiones HTTP

Habilita el logging en `ApiProvider`:

```dart
_dio.interceptors.add(
  LogInterceptor(
    requestBody: true,
    responseBody: true,
  ),
);
```

### Usar Postman para Probar Endpoints

1. Crear colección en Postman
2. Guardar el token en una variable:
   ```
   {{token}} = response.data.token
   ```
3. Usar en el header: `Authorization: Bearer {{token}}`

## 📋 Checklist de Integración

- [ ] URL de API configurada correctamente
- [ ] Endpoints implementados en el backend
- [ ] Token JWT funcionando
- [ ] Login/Registro probado
- [ ] CRUD de usuarios funcionando
- [ ] CRUD de ciudades funcionando
- [ ] Manejo de errores implementado
- [ ] Token se envía en las peticiones
- [ ] Logout/Clear token implementado

## 🆘 Solución de Problemas

### Error: "No tienes conexión"
- Verifica la URL de la API
- Comprueba que el servidor está corriendo
- Revisa los logs en Postman/Thunder Client

### Error: "Token inválido"
- Asegúrate de estar enviando el token correctamente
- Verifica que el token no haya expirado
- Revisa el formato: `Bearer {token}`

### Error: "CORS"
- Configura CORS en tu backend
- Agrega los headers necesarios

---

**Para más ayuda, revisa la documentación oficial de Dio y GetX**
