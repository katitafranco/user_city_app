import 'package:user_city_app/app/data/providers/api_provider.dart';
import 'package:user_city_app/modules/cities/models/city_models.dart';

/// Repositorio para manejar operaciones CRUD de ciudades
class CityRepository {
  final ApiProvider apiProvider;

  CityRepository({required this.apiProvider});

  /// Obtiene la lista de todas las ciudades
  Future<Map<String, dynamic>> getAllCities() async {
    try {
      final response = await apiProvider.getRequest('/cities');
      if (response['statusCode'] == 200) {
        final List<City> cities = [];
        final data = response['data'];
        if (data is List) {
          cities.addAll(data.map((e) => City.fromJson(e)));
        }
        return {
          'statusCode': 200,
          'message': 'Ciudades obtenidas',
          'data': cities,
          'error': null,
        };
      }
      return response;
    } catch (e) {
      return {
        'statusCode': 500,
        'message': 'Error',
        'data': null,
        'error': e.toString(),
      };
    }
  }

  /// Obtiene una ciudad por ID
  Future<Map<String, dynamic>> getCityById(int id) async {
    try {
      final response = await apiProvider.getRequest('/cities/$id');
      if (response['statusCode'] == 200) {
        final city = City.fromJson(response['data']);
        return {
          'statusCode': 200,
          'message': 'Ciudad obtenida',
          'data': city,
          'error': null,
        };
      }
      return response;
    } catch (e) {
      return {
        'statusCode': 500,
        'message': 'Error',
        'data': null,
        'error': e.toString(),
      };
    }
  }

  /// Crea una nueva ciudad
  Future<Map<String, dynamic>> createCity({
    required String cityName,
    required String cityCode,
    required String cityCountryCode,
  }) async {
    try {
      final request = CityRequest(
        cityName: cityName,
        cityCode: cityCode,
        cityCountryCode: cityCountryCode,
      );
      final response = await apiProvider.postRequest(
        '/cities',
        body: request.toJson(),
      );
      if (response['statusCode'] == 200 || response['statusCode'] == 201) {
        final city = City.fromJson(response['data']);
        return {
          'statusCode': response['statusCode'],
          'message': 'Ciudad creada',
          'data': city,
          'error': null,
        };
      }
      return response;
    } catch (e) {
      return {
        'statusCode': 500,
        'message': 'Error',
        'data': null,
        'error': e.toString(),
      };
    }
  }

  /// Actualiza una ciudad existente
  Future<Map<String, dynamic>> updateCity(
    int id, {
    String? cityName,
    String? cityCode,
    String? cityCountryCode,
  }) async {
    try {
      final request = CityUpdateRequest(
        cityName: cityName,
        cityCode: cityCode,
        cityCountryCode: cityCountryCode,
      );

      final response = await apiProvider.patchRequest(
        '/cities/$id',
        body: request.toJson(),
      );
      if (response['statusCode'] == 200) {
        final city = City.fromJson(response['data']);
        return {
          'statusCode': 200,
          'message': 'Ciudad actualizada',
          'data': city,
          'error': null,
        };
      }
      return response;
    } catch (e) {
      return {
        'statusCode': 500,
        'message': 'Error',
        'data': null,
        'error': e.toString(),
      };
    }
  }

  /// Elimina una ciudad (eliminación lógica)
  Future<Map<String, dynamic>> deleteCity(int id) async {
    try {
      final response = await apiProvider.deleteRequest('/cities/$id');
      return response;
    } catch (e) {
      return {
        'statusCode': 500,
        'message': 'Error',
        'data': null,
        'error': e.toString(),
      };
    }
  }
}
