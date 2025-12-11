import 'package:get/get.dart';
import 'package:user_city_app/app/data/providers/api_provider.dart';
import 'package:user_city_app/app/data/repositories/user_repository.dart';
import 'package:user_city_app/modules/users/controllers/user_controller.dart';

/// Binding de usuarios
/// Inyecta las dependencias necesarias para el módulo de usuarios
class UserBinding implements Bindings {
  @override
  void dependencies() {
    // Inyecta el repositorio de usuarios con acceso a ApiProvider
    Get.lazyPut<UserRepository>(
      () => UserRepository(
        apiProvider: Get.find<ApiProvider>(),
      ),
      fenix: true,
    );

    // Inyecta el controlador de usuarios con su repositorio
    Get.lazyPut<UserController>(
      () => UserController(
        userRepository: Get.find<UserRepository>(),
      ),
      fenix: true,
    );
  }
}
