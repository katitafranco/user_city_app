import 'package:get/get.dart';
import 'package:user_city_app/app/data/repositories/login_repository.dart';
import 'package:user_city_app/modules/auth/models/auth_models.dart';
import 'package:logger/logger.dart';

/// Controlador para manejar la lógica de login
/// Gestiona estado reactivo, validaciones y llamadas al repositorio
class LoginController extends GetxController {
  final LoginRepository loginRepository;

  LoginController({required this.loginRepository});

  /// Variables reactivas
  final email = ''.obs;
  final password = ''.obs;
  final isLoading = false.obs;
  final errorEmail = ''.obs;
  final errorPassword = ''.obs;
  final loginResponse = Rxn<LoginResponse>();

  /// Valida el email ingresado
  bool _validateEmail(String value) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(value);
  }

  /// Valida la contraseña
  /// No permite espacios ni emojis
  bool _validatePassword(String value) {
    if (value.isEmpty) return false;
    if (value.contains(' ')) return false;
    // Verifica que no contenga emojis
    final emojiRegex = RegExp(
      r'[\u{1F300}-\u{1F9FF}]|[\u{2600}-\u{26FF}]|[\u{2700}-\u{27BF}]',
      unicode: true,
    );
    return !emojiRegex.hasMatch(value);
  }

  /// Limpia los errores de validación
  void clearErrors() {
    errorEmail.value = '';
    errorPassword.value = '';
  }

  /// Valida todos los campos antes de enviar
  bool _validateFields() {
    clearErrors();
    bool isValid = true;

    if (email.value.isEmpty) {
      errorEmail.value = 'Email requerido';
      isValid = false;
    } else if (!_validateEmail(email.value)) {
      errorEmail.value = 'Email inválido';
      isValid = false;
    }

    if (password.value.isEmpty) {
      errorPassword.value = 'Contraseña requerida';
      isValid = false;
    } else if (!_validatePassword(password.value)) {
      errorPassword.value = 'Contraseña no válida (sin espacios ni emojis)';
      isValid = false;
    }

    return isValid;
  }

  /// Realiza el login
  Future<void> login() async {
    if (!_validateFields()) return;
    var logger = Logger();
    isLoading.value = true;
    try {
      final result = await loginRepository.login(
        userEmail: email.value,
        userPassword: password.value,
      );

      if (result['statusCode'] == 200 || result['statusCode'] == 201) {
        logger.i(result); // info
        logger.e(result); // error

        //loginResponse.value = result['data'];

        final token = result['data'] as String;
        loginResponse.value = LoginResponse(token: token);

        Get.snackbar('Éxito', 'Login realizado correctamente');
        // Navegar a página de usuarios
        Get.offAllNamed('/users');
      } else {
        Get.snackbar(
          'Error',
          result['message'] ?? 'Error en login',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar('Error', 'Error en login: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }
}
