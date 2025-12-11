import 'package:get/get.dart';
import 'package:user_city_app/app/data/providers/api_provider.dart';
import 'package:user_city_app/app/data/repositories/city_repository.dart';
import 'package:user_city_app/app/data/repositories/login_repository.dart';
import 'package:user_city_app/app/data/repositories/user_repository.dart';
import 'package:user_city_app/modules/auth/controllers/login_controller.dart';
import 'package:user_city_app/modules/auth/controllers/register_controller.dart';
import 'package:user_city_app/modules/cities/controllers/city_controller.dart';
import 'package:user_city_app/modules/users/controllers/user_controller.dart';

/// Binding para inyectar dependencias de toda la aplicación
/// Se ejecuta al inicio de la app para configurar los controladores
/// y repositorios necesarios
class AppBinding extends Bindings {
  @override
  void dependencies() {
    // 1. Inyectar ApiProvider
    Get.lazyPut<ApiProvider>(
      () => ApiProvider(),
      fenix: true,
    );

    // 2. Inyectar Repositories
    Get.lazyPut<LoginRepository>(
      () => LoginRepository(apiProvider: Get.find<ApiProvider>()),
      fenix: true,
    );

    Get.lazyPut<UserRepository>(
      () => UserRepository(apiProvider: Get.find<ApiProvider>()),
      fenix: true,
    );

    Get.lazyPut<CityRepository>(
      () => CityRepository(apiProvider: Get.find<ApiProvider>()),
      fenix: true,
    );

    // 3. Inyectar Controllers
    Get.lazyPut<LoginController>(
      () => LoginController(loginRepository: Get.find<LoginRepository>()),
      fenix: true,
    );

    Get.lazyPut<RegisterController>(
      () => RegisterController(loginRepository: Get.find<LoginRepository>()),
      fenix: true,
    );

    Get.lazyPut<UserController>(
      () => UserController(userRepository: Get.find<UserRepository>()),
      fenix: true,
    );

    Get.lazyPut<CityController>(
      () => CityController(cityRepository: Get.find<CityRepository>()),
      fenix: true,
    );
  }
}
