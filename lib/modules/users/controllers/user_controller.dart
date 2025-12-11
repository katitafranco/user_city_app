import 'package:get/get.dart';
import 'package:user_city_app/app/data/repositories/user_repository.dart';
import 'package:user_city_app/modules/users/models/user_models.dart';

/// Controlador para manejar la lógica CRUD de usuarios
class UserController extends GetxController {
  final UserRepository userRepository;

  UserController({required this.userRepository});

  /// Variables reactivas
  final users = <User>[].obs;
  final isLoading = false.obs;
  final selectedUser = Rxn<User>();
  final userEmail = ''.obs;
  final userPassword = ''.obs;
  final userFullName = ''.obs;
  final userLastName = ''.obs;
  final userCity = Rxn<int>();
  final userPhone = ''.obs;
  final errorUserEmail = ''.obs;
  final errorUserPassword = ''.obs;
  final errorUserFullName = ''.obs;
  final errorUserLastName = ''.obs;

  @override
  void onInit() {
    super.onInit();
    getAllUsers();
  }

  /// Obtiene todos los usuarios
  Future<void> getAllUsers() async {
    isLoading.value = true;
    try {
      final result = await userRepository.getAllUsers();
      if (result['statusCode'] == 200) {
        users.value = result['data'] ?? [];
      } else {
        Get.snackbar('Error', result['message']);
      }
    } catch (e) {
      Get.snackbar('Error', 'Error al cargar usuarios: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// Obtiene un usuario por ID
  Future<void> getUserById(int id) async {
    isLoading.value = true;
    try {
      final result = await userRepository.getUserById(id);
      if (result['statusCode'] == 200) {
        selectedUser.value = result['data'];
      } else {
        Get.snackbar('Error', result['message']);
      }
    } catch (e) {
      Get.snackbar('Error', 'Error al cargar usuario: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// Valida el email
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
    return true;
  }

  /// Limpia los errores
  void clearErrors() {
    errorUserEmail.value = '';
    errorUserPassword.value = '';
    errorUserFullName.value = '';
    errorUserLastName.value = '';
  }

  /// Valida los campos
  bool _validateFields() {
    clearErrors();
    bool isValid = true;

    if (userEmail.value.isEmpty) {
      errorUserEmail.value = 'Email requerido';
      isValid = false;
    } else if (!_validateEmail(userEmail.value)) {
      errorUserEmail.value = 'Email inválido';
      isValid = false;
    }

    if (userPassword.value.isEmpty) {
      errorUserPassword.value = 'Contraseña requerida';
      isValid = false;
    } else if (!_validatePassword(userPassword.value)) {
      errorUserPassword.value = 'Contraseña no válida';
      isValid = false;
    }

    if (userFullName.value.isEmpty) {
      errorUserFullName.value = 'Nombre completo requerido';
      isValid = false;
    }

    if (userLastName.value.isEmpty) {
      errorUserLastName.value = 'Apellido requerido';
      isValid = false;
    }

    return isValid;
  }

  /// Crea un nuevo usuario
  Future<void> createUser() async {
    if (!_validateFields()) return;

    isLoading.value = true;
    try {
      final result = await userRepository.createUser(
        userEmail: userEmail.value,
        userPassword: userPassword.value,
        userFullName: userFullName.value,
        userLastName: userLastName.value,
        userCity: userCity.value ?? 1,
        userPhone: userPhone.value.isNotEmpty ? userPhone.value : null,
      );

      if (result['statusCode'] == 200 || result['statusCode'] == 201) {
        users.add(result['data']);
        clearForm();
        Get.snackbar('Éxito', 'Usuario creado correctamente');
      } else {
        Get.snackbar('Error', result['message']);
      }
    } catch (e) {
      Get.snackbar('Error', 'Error al crear usuario: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// Actualiza un usuario existente
  Future<void> updateUser(int id) async {
    if (!_validateFields()) return;

    isLoading.value = true;
    try {
      final result = await userRepository.updateUser(
        id,
        userEmail: userEmail.value,
        userFullName: userFullName.value,
        userLastName: userLastName.value,
        userCity: userCity.value,
        userPhone: userPhone.value.isNotEmpty ? userPhone.value : null,
      );

      if (result['statusCode'] == 200) {
        final index = users.indexWhere((u) => u.id == id);
        if (index != -1) {
          users[index] = result['data'];
        }
        clearForm();
        Get.snackbar('Éxito', 'Usuario actualizado correctamente');
      } else {
        Get.snackbar('Error', result['message']);
      }
    } catch (e) {
      Get.snackbar('Error', 'Error al actualizar usuario: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// Elimina un usuario (eliminación lógica)
  Future<void> deleteUser(int id) async {
    isLoading.value = true;
    try {
      final result = await userRepository.deleteUser(id);

      if (result['statusCode'] == 200) {
        users.removeWhere((u) => u.id == id);
        Get.snackbar('Éxito', 'Usuario eliminado correctamente');
      } else {
        Get.snackbar('Error', result['message']);
      }
    } catch (e) {
      Get.snackbar('Error', 'Error al eliminar usuario: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// Limpia el formulario
  void clearForm() {
    userEmail.value = '';
    userPassword.value = '';
    userFullName.value = '';
    userLastName.value = '';
    userCity.value = null;
    userPhone.value = '';
    clearErrors();
  }

  /// Carga los datos de un usuario en el formulario para edición
  void loadUserToForm(User user) {
    userEmail.value = user.userEmail;
    userFullName.value = user.userFullName;
    userLastName.value = user.userLastName;
    userCity.value = user.userCity;
    userPhone.value = user.userPhone ?? '';
    // userPassword no se carga por seguridad
  }
}
