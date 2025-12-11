import 'package:get/get.dart';
import 'package:user_city_app/app/data/repositories/city_repository.dart';
import 'package:user_city_app/modules/cities/models/city_models.dart';

/// Controlador para manejar la lógica CRUD de ciudades
class CityController extends GetxController {
  final CityRepository cityRepository;

  CityController({required this.cityRepository});

  /// Variables reactivas
  final cities = <City>[].obs;
  final isLoading = false.obs;
  final selectedCity = Rxn<City>();
  final cityName = ''.obs;
  final cityCode = ''.obs;
  final cityCountryCode = ''.obs;
  final errorCityName = ''.obs;
  final errorCityCode = ''.obs;
  final errorCityCountryCode = ''.obs;

  @override
  void onInit() {
    super.onInit();
    getAllCities();
  }

  /// Obtiene todas las ciudades
  Future<void> getAllCities() async {
    isLoading.value = true;
    try {
      final result = await cityRepository.getAllCities();
      if (result['statusCode'] == 200) {
        cities.value = result['data'] ?? [];
      } else {
        Get.snackbar('Error', result['message']);
      }
    } catch (e) {
      Get.snackbar('Error', 'Error al cargar ciudades: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// Obtiene una ciudad por ID
  Future<void> getCityById(int id) async {
    isLoading.value = true;
    try {
      final result = await cityRepository.getCityById(id);
      if (result['statusCode'] == 200) {
        selectedCity.value = result['data'];
      } else {
        Get.snackbar('Error', result['message']);
      }
    } catch (e) {
      Get.snackbar('Error', 'Error al cargar ciudad: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// Limpia los errores
  void clearErrors() {
    errorCityName.value = '';
    errorCityCode.value = '';
    errorCityCountryCode.value = '';
  }

  /// Valida los campos
  bool _validateFields() {
    clearErrors();
    bool isValid = true;

    if (cityName.value.isEmpty) {
      errorCityName.value = 'Nombre de ciudad requerido';
      isValid = false;
    }

    if (cityCode.value.isEmpty) {
      errorCityCode.value = 'Código de ciudad requerido';
      isValid = false;
    }

    if (cityCountryCode.value.isEmpty) {
      errorCityCountryCode.value = 'Código de país requerido';
      isValid = false;
    }

    return isValid;
  }

  /// Crea una nueva ciudad
  Future<void> createCity() async {
    if (!_validateFields()) return;

    isLoading.value = true;
    try {
      final result = await cityRepository.createCity(
        cityName: cityName.value,
        cityCode: cityCode.value,
        cityCountryCode: cityCountryCode.value,
      );

      if (result['statusCode'] == 200 || result['statusCode'] == 201) {
        cities.add(result['data']);
        clearForm();
        Get.snackbar('Éxito', 'Ciudad creada correctamente');
      } else {
        Get.snackbar('Error', result['message']);
      }
    } catch (e) {
      Get.snackbar('Error', 'Error al crear ciudad: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// Actualiza una ciudad existente
  Future<void> updateCity(int id) async {
    if (!_validateFields()) return;

    isLoading.value = true;
    try {
      final result = await cityRepository.updateCity(
        id,
        cityName: cityName.value,
        cityCode: cityCode.value,
        cityCountryCode: cityCountryCode.value,
      );

      if (result['statusCode'] == 200) {
        final index = cities.indexWhere((c) => c.id == id);
        if (index != -1) {
          cities[index] = result['data'];
        }
        clearForm();
        Get.snackbar('Éxito', 'Ciudad actualizada correctamente');
      } else {
        Get.snackbar('Error', result['message']);
      }
    } catch (e) {
      Get.snackbar('Error', 'Error al actualizar ciudad: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// Elimina una ciudad (eliminación lógica)
  Future<void> deleteCity(int id) async {
    isLoading.value = true;
    try {
      final result = await cityRepository.deleteCity(id);

      if (result['statusCode'] == 200) {
        cities.removeWhere((c) => c.id == id);
        Get.snackbar('Éxito', 'Ciudad eliminada correctamente');
      } else {
        Get.snackbar('Error', result['message']);
      }
    } catch (e) {
      Get.snackbar('Error', 'Error al eliminar ciudad: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// Limpia el formulario
  void clearForm() {
    cityName.value = '';
    cityCode.value = '';
    cityCountryCode.value = '';
    clearErrors();
  }

  /// Carga los datos de una ciudad en el formulario para edición
  void loadCityToForm(City city) {
    cityName.value = city.cityName;
    cityCode.value = city.cityCode;
    cityCountryCode.value = city.cityCountryCode;
  }
}
