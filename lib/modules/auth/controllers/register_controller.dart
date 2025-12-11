import 'package:get/get.dart';
import 'package:user_city_app/app/data/repositories/login_repository.dart';
import 'package:user_city_app/modules/auth/models/auth_models.dart';

/// Controlador para manejar la lógica de registro
/// Gestiona estado reactivo, validaciones y llamadas al repositorio
class RegisterController extends GetxController {
  final LoginRepository loginRepository;

  RegisterController({required this.loginRepository});

  /// Variables reactivas
  final email = ''.obs;
  final password = ''.obs;
  final passwordConfirm = ''.obs;
  final name = ''.obs;
  final isLoading = false.obs;
  final errorEmail = ''.obs;
  final errorPassword = ''.obs;
  final errorPasswordConfirm = ''.obs;
  final registerResponse = Rxn<RegisterResponse>();

  /// Valida el email ingresado
  bool _validateEmail(String value) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(value);
  }

  /// Valida la contraseña
  bool _validatePassword(String value) {
    if (value.isEmpty) return false;
    if (value.contains(' ')) return false;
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
    errorPasswordConfirm.value = '';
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

    if (passwordConfirm.value.isEmpty) {
      errorPasswordConfirm.value = 'Confirmar contraseña requerida';
      isValid = false;
    } else if (password.value != passwordConfirm.value) {
      errorPasswordConfirm.value = 'Las contraseñas no coinciden';
      isValid = false;
    }

    return isValid;
  }

  /// Realiza el registro
  Future<void> register() async {
    if (!_validateFields()) return;

    isLoading.value = true;
    try {
      final result = await loginRepository.register(
        email: email.value,
        password: password.value,
        passwordConfirm: passwordConfirm.value,
        name: name.value.isNotEmpty ? name.value : null,
      );

      if (result['statusCode'] == 200 || result['statusCode'] == 201) {
        registerResponse.value = result['data'];
        Get.snackbar('Éxito', 'Registro realizado correctamente');
        // Navegar a login o auto-login
        // Get.offAllNamed('/login');
      } else {
        Get.snackbar(
          'Error',
          result['message'] ?? 'Error en registro',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar('Error', 'Error en registro: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }
}
