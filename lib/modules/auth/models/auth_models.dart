/// Modelo para la solicitud de login
class LoginRequest {
  final String email;
  final String password;

  LoginRequest({
    required this.email,
    required this.password,
  });

  /// Convierte el modelo a JSON para enviar en la petición
  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
    };
  }
}

/// Modelo para la respuesta de login
class LoginResponse {
  final int? id;
  final String? email;
  final String? token;
  final String? message;

  LoginResponse({
    this.id,
    this.email,
    required this.token,
    this.message,
  });

  /// Crea una instancia desde JSON
  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    /* return LoginResponse(
      id: json['id'],
      email: json['email'] ?? '',
      token: json['token'],
      message: json['message'],
    ); */
     return LoginResponse(token: json['token']);

  }
}

/// Modelo para la solicitud de registro
class RegisterRequest {
  final String email;
  final String password;
  final String passwordConfirm;
  final String? name;

  RegisterRequest({
    required this.email,
    required this.password,
    required this.passwordConfirm,
    this.name,
  });

  /// Convierte el modelo a JSON
  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'password_confirm': passwordConfirm,
      if (name != null) 'name': name,
    };
  }
}

/// Modelo para la respuesta de registro
class RegisterResponse {
  final int? id;
  final String email;
  final String? message;
  final String? token;

  RegisterResponse({
    this.id,
    required this.email,
    this.message,
    this.token,
  });

  /// Crea una instancia desde JSON
  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    return RegisterResponse(
      id: json['id'],
      email: json['email'] ?? '',
      message: json['message'],
      token: json['token'],
    );
  }
}
