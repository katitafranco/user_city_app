import 'package:get/get.dart';
import 'package:user_city_app/app/data/providers/api_provider.dart';
import 'package:user_city_app/app/data/repositories/city_repository.dart';
import 'package:user_city_app/modules/cities/controllers/city_controller.dart';

/// Binding de ciudades
/// Inyecta las dependencias necesarias para el módulo de ciudades
class CityBinding implements Bindings {
  @override
  void dependencies() {
    // Inyecta el repositorio de ciudades con acceso a ApiProvider
    Get.lazyPut<CityRepository>(
      () => CityRepository(
        apiProvider: Get.find<ApiProvider>(),
      ),
      fenix: true,
    );

    // Inyecta el controlador de ciudades con su repositorio
    Get.lazyPut<CityController>(
      () => CityController(
        cityRepository: Get.find<CityRepository>(),
      ),
      fenix: true,
    );
  }
}
