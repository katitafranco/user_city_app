// Archivo de configuración centralizada para la aplicación
// Modifica estos valores según tus necesidades

// URL base de la API
// IMPORTANTE: Cambiar por tu API real
const baseUrlApi = "http://10.0.2.2:3020";

// Tiempos de espera para peticiones (en segundos)
const connectTimeout = 30;
const receiveTimeout = 30;
const sendTimeout = 30;

/// Configuración de validaciones
/// Email regex pattern
const emailPattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';

/// Longitud mínima de contraseña
const minPasswordLength = 6;

/// Configuración de rutas
const initialRoute = '/login';

/// Nombres de rutas
class RoutesConfig {
  static const String login = '/login';
  static const String register = '/register';
  static const String userList = '/users';
  static const String userForm = '/users/form';
  static const String cityList = '/cities';
  static const String cityForm = '/cities/form';
}

/// Mensajes de error comunes
class ErrorMessages {
  static const String emailRequired = 'Email requerido';
  static const String emailInvalid = 'Email inválido';
  static const String passwordRequired = 'Contraseña requerida';
  static const String passwordInvalid = 'Contraseña no válida (sin espacios ni emojis)';
  static const String passwordConfirmRequired = 'Confirmar contraseña requerida';
  static const String passwordMismatch = 'Las contraseñas no coinciden';
  static const String nameRequired = 'Nombre requerido';
  static const String connectionError = 'Error de conexión';
  static const String timeoutError = 'Tiempo agotado';
  static const String serverError = 'Error del servidor';
  static const String unknownError = 'Error desconocido';
}

/// Mensajes de éxito
class SuccessMessages {
  static const String loginSuccess = 'Login realizado correctamente';
  static const String registerSuccess = 'Registro realizado correctamente';
  static const String userCreated = 'Usuario creado correctamente';
  static const String userUpdated = 'Usuario actualizado correctamente';
  static const String userDeleted = 'Usuario eliminado correctamente';
  static const String cityCreated = 'Ciudad creada correctamente';
  static const String cityUpdated = 'Ciudad actualizada correctamente';
  static const String cityDeleted = 'Ciudad eliminada correctamente';
}
