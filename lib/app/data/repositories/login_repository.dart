import 'package:user_city_app/app/data/providers/api_provider.dart';
import 'package:user_city_app/modules/auth/models/auth_models.dart';
import 'package:logger/logger.dart';

/// Repositorio para manejar todas las operaciones de autenticación
/// Comunica con ApiProvider para realizar peticiones HTTP
class LoginRepository {
  final ApiProvider apiProvider;

  LoginRepository({required this.apiProvider});

  /// Realiza login con email y contraseña
  /// Retorna Map con statusCode, message, data (token) y error
  Future<Map<String, dynamic>> login({
    required String userEmail,
    required String userPassword,
  }) async {
    try {
      final body = {
        'strategy': 'local',
        'userEmail': userEmail,
        'userPassword': userPassword,
      };

      final response = await apiProvider.postRequest(
        '/authentication',
        body: body,
      );

      var logger = Logger();
      logger.i(response['statusCode']); // info
      logger.e(response['statusCode']); // error

      if (response['statusCode'] == 200 || response['statusCode'] == 201) {
        // Extraer token del response
        final token =
            response['data']['accessToken'] ?? response['data']['token'];

        if (token != null) {
          // Guardar token en storage
          await apiProvider.setAuthToken(token);

          return {
            'statusCode': response['statusCode'],
            'message': 'Login exitoso',
            'data': token,
            'error': null,
          };
        } else {
          return {
            'statusCode': 500,
            'message': 'Token no recibido',
            'data': null,
            'error': 'No token in response',
          };
        }
      } else {
        return {
          'statusCode': response['statusCode'],
          'message': response['message'],
          'data': null,
          'error': response['error'],
        };
      }
    } catch (e) {
      return {
        'statusCode': 500,
        'message': 'Error en login',
        'data': null,
        'error': e.toString(),
      };
    }
  }

  /// Realiza registro de nuevo usuario
  Future<Map<String, dynamic>> register({
    required String email,
    required String password,
    required String passwordConfirm,
    String? name,
  }) async {
    try {
      final request = RegisterRequest(
        email: email,
        password: password,
        passwordConfirm: passwordConfirm,
        name: name,
      );
      final response = await apiProvider.postRequest(
        '/register',
        body: request.toJson(),
      );

      if (response['statusCode'] == 200 || response['statusCode'] == 201) {
        final registerResponse = RegisterResponse.fromJson(
          response['data'] ?? {},
        );
        return {
          'statusCode': response['statusCode'],
          'message': response['message'],
          'data': registerResponse,
          'error': null,
        };
      } else {
        return {
          'statusCode': response['statusCode'],
          'message': response['message'],
          'data': null,
          'error': response['error'],
        };
      }
    } catch (e) {
      return {
        'statusCode': 500,
        'message': 'Error en registro',
        'data': null,
        'error': e.toString(),
      };
    }
  }
}
