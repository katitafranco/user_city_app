import 'package:user_city_app/app/data/providers/api_provider.dart';
import 'package:user_city_app/modules/users/models/user_models.dart';

/// Repositorio para manejar operaciones CRUD de usuarios
class UserRepository {
  final ApiProvider apiProvider;

  UserRepository({required this.apiProvider});

  /// Obtiene la lista de todos los usuarios
  Future<Map<String, dynamic>> getAllUsers() async {
    try {
      final response = await apiProvider.getRequest('/users');
      if (response['statusCode'] == 200) {
        final List<User> users = [];
        final data = response['data'];
        if (data is List) {
          users.addAll(data.map((e) => User.fromJson(e)));
        }
        return {
          'statusCode': 200,
          'message': 'Usuarios obtenidos',
          'data': users,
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

  /// Obtiene un usuario por ID
  Future<Map<String, dynamic>> getUserById(int id) async {
    try {
      final response = await apiProvider.getRequest('/users/$id');
      if (response['statusCode'] == 200) {
        final user = User.fromJson(response['data']);
        return {
          'statusCode': 200,
          'message': 'Usuario obtenido',
          'data': user,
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

  /// Crea un nuevo usuario
  Future<Map<String, dynamic>> createUser({
    required String userEmail,
    required String userPassword,
    required String userFullName,
    required String userLastName,
    required int userCity,
    String? userPhone,
    String? userPhoneEmergency,
    String? userEmailEmergency,
    String? userImageProfile,
  }) async {
    try {
      final request = UserRequest(
        userEmail: userEmail,
        userPassword: userPassword,
        userFullName: userFullName,
        userLastName: userLastName,
        userCity: userCity,
        userPhone: userPhone,
        userPhoneEmergency: userPhoneEmergency,
        userEmailEmergency: userEmailEmergency,
        userImageProfile: userImageProfile,
      );
      final response = await apiProvider.postRequest(
        '/users',
        body: request.toJson(),
      );
      if (response['statusCode'] == 200 || response['statusCode'] == 201) {
        final user = User.fromJson(response['data']);
        return {
          'statusCode': response['statusCode'],
          'message': 'Usuario creado',
          'data': user,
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

  /// Actualiza un usuario existente
  Future<Map<String, dynamic>> updateUser(
    int id, {
    String? userEmail,
    String? userFullName,
    String? userLastName,
    int? userCity,
    String? userPhone,
    String? userPhoneEmergency,
    String? userEmailEmergency,
    String? userImageProfile,
  }) async {
    try {
      final request = UserUpdateRequest(
        userEmail: userEmail,
        userFullName: userFullName,
        userLastName: userLastName,
        userCity: userCity,
        userPhone: userPhone,
        userPhoneEmergency: userPhoneEmergency,
        userEmailEmergency: userEmailEmergency,
        userImageProfile: userImageProfile,
      );

      final response = await apiProvider.patchRequest(
        '/users/$id',
        body: request.toJson(),
      );
      if (response['statusCode'] == 200) {
        final user = User.fromJson(response['data']);
        return {
          'statusCode': 200,
          'message': 'Usuario actualizado',
          'data': user,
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

  /// Elimina un usuario (eliminación lógica)
  Future<Map<String, dynamic>> deleteUser(int id) async {
    try {
      final response = await apiProvider.deleteRequest('/users/$id');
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
