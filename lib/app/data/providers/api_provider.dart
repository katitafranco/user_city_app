import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:user_city_app/app/config/app_config.dart';

/// Clase que maneja todas las peticiones HTTP usando Dio
/// Incluye autenticación, manejo de tokens y errores
class ApiProvider {
  late Dio _dio;
  final _storage = GetStorage();
  static const String _tokenKey = 'jwt_token';
  static const String _baseUrl = 'http://10.0.2.2:3020';

  ApiProvider() {
    _initializeDio();
  }

  /// Inicializa Dio con configuración base
  void _initializeDio() {
    _dio = Dio(
      BaseOptions(
        baseUrl: _baseUrl,
        connectTimeout: Duration(seconds: connectTimeout),
        receiveTimeout: Duration(seconds: receiveTimeout),
        sendTimeout: Duration(seconds: sendTimeout),
        contentType: 'application/json',
      ),
    );

    // Agregar interceptor para incluir token en headers
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = _storage.read(_tokenKey);
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
      ),
    );
  }

  /// Realiza una petición GET
  Future<Map<String, dynamic>> getRequest(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.get(
        endpoint,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      return {
        'statusCode': response.statusCode,
        'message': 'Éxito',
        'data': response.data,
        'error': null,
      };
    } on DioException catch (e) {
      return _handleError(e);
    } catch (e) {
      return {
        'statusCode': 500,
        'message': 'Error desconocido',
        'data': null,
        'error': e.toString(),
      };
    }
  }

  /// Realiza una petición POST
  Future<Map<String, dynamic>> postRequest(
    String endpoint, {
    required Map<String, dynamic> body,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.post(
        endpoint,
        data: body,
        options: Options(headers: headers),
      );
      return {
        'statusCode': response.statusCode,
        'message': 'Éxito',
        'data': response.data,
        'error': null,
      };
    } on DioException catch (e) {
      return _handleError(e);
    } catch (e) {
      return {
        'statusCode': 500,
        'message': 'Error desconocido',
        'data': null,
        'error': e.toString(),
      };
    }
  }

  /// Realiza una petición PATCH (para actualizar)
  Future<Map<String, dynamic>> patchRequest(
    String endpoint, {
    required Map<String, dynamic> body,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.patch(
        endpoint,
        data: body,
        options: Options(headers: headers),
      );
      return {
        'statusCode': response.statusCode,
        'message': 'Éxito',
        'data': response.data,
        'error': null,
      };
    } on DioException catch (e) {
      return _handleError(e);
    } catch (e) {
      return {
        'statusCode': 500,
        'message': 'Error desconocido',
        'data': null,
        'error': e.toString(),
      };
    }
  }

  /// Realiza una petición DELETE
  Future<Map<String, dynamic>> deleteRequest(
    String endpoint, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.delete(
        endpoint,
        data: body,
        options: Options(headers: headers),
      );
      return {
        'statusCode': response.statusCode,
        'message': 'Eliminado',
        'data': response.data,
        'error': null,
      };
    } on DioException catch (e) {
      return _handleError(e);
    } catch (e) {
      return {
        'statusCode': 500,
        'message': 'Error desconocido',
        'data': null,
        'error': e.toString(),
      };
    }
  }

  /// Maneja errores de Dio
  Map<String, dynamic> _handleError(DioException error) {
    String message = 'Error desconocido';
    int statusCode = 500;

    if (error.response != null) {
      statusCode = error.response!.statusCode ?? 500;
      // Intentar obtener mensaje del backend
      if (error.response!.data is Map) {
        message = error.response!.data['message'] ??
            error.response!.data['error'] ??
            'Error del servidor';
      } else {
        message = error.message ?? 'Error del servidor';
      }
    } else if (error.type == DioExceptionType.connectionTimeout) {
      message = 'Tiempo de conexión agotado';
      statusCode = 408;
    } else if (error.type == DioExceptionType.receiveTimeout) {
      message = 'Tiempo de respuesta agotado';
      statusCode = 408;
    } else if (error.type == DioExceptionType.unknown) {
      message = 'Error de conexión';
      statusCode = 0;
    }

    return {
      'statusCode': statusCode,
      'message': message,
      'data': null,
      'error': error.toString(),
    };
  }

  /// Guarda el token JWT en storage local
  Future<void> setAuthToken(String token) async {
    await _storage.write(_tokenKey, token);
  }

  /// Obtiene el token JWT guardado
  String? getAuthToken() {
    return _storage.read(_tokenKey);
  }

  /// Elimina el token JWT
  Future<void> clearAuthToken() async {
    await _storage.remove(_tokenKey);
  }

  /// Verifica si hay un token guardado
  bool hasToken() {
    return _storage.hasData(_tokenKey);
  }

  /// Obtiene instancia de Dio
  Dio getDioInstance() => _dio;
}
