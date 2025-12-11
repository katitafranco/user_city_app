/// Modelo para la solicitud de crear ciudad
class CityRequest {
  final String cityName;
  final String cityCode;
  final String cityCountryCode;

  CityRequest({
    required this.cityName,
    required this.cityCode,
    required this.cityCountryCode,
  });

  /// Convierte el modelo a JSON
  Map<String, dynamic> toJson() {
    return {
      'cityName': cityName,
      'cityCode': cityCode,
      'cityCountryCode': cityCountryCode,
    };
  }
}

/// Modelo para actualizar ciudad
class CityUpdateRequest {
  final String? cityName;
  final String? cityCode;
  final String? cityCountryCode;

  CityUpdateRequest({
    this.cityName,
    this.cityCode,
    this.cityCountryCode,
  });

  /// Convierte el modelo a JSON (solo incluye campos no nulos)
  Map<String, dynamic> toJson() {
    return {
      if (cityName != null) 'cityName': cityName,
      if (cityCode != null) 'cityCode': cityCode,
      if (cityCountryCode != null) 'cityCountryCode': cityCountryCode,
    };
  }
}

/// Modelo para la respuesta de ciudad
class CityResponse {
  final int? id;
  final String cityName;
  final String cityCode;
  final String cityCountryCode;
  final bool state;
  final String? createdAt;
  final String? updatedAt;

  CityResponse({
    this.id,
    required this.cityName,
    required this.cityCode,
    required this.cityCountryCode,
    this.state = true,
    this.createdAt,
    this.updatedAt,
  });

  /// Crea una instancia desde JSON
  factory CityResponse.fromJson(Map<String, dynamic> json) {
    return CityResponse(
      id: json['id'],
      cityName: json['cityName'] ?? '',
      cityCode: json['cityCode'] ?? '',
      cityCountryCode: json['cityCountryCode'] ?? '',
      state: json['state'] ?? true,
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }

  /// Convierte a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'cityName': cityName,
      'cityCode': cityCode,
      'cityCountryCode': cityCountryCode,
      'state': state,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}

/// Modelo para ciudad en lista
class City {
  final int id;
  final String cityName;
  final String cityCode;
  final String cityCountryCode;
  final bool state;

  City({
    required this.id,
    required this.cityName,
    required this.cityCode,
    required this.cityCountryCode,
    this.state = true,
  });

  /// Crea desde JSON
  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json['id'] ?? 0,
      cityName: json['cityName'] ?? '',
      cityCode: json['cityCode'] ?? '',
      cityCountryCode: json['cityCountryCode'] ?? '',
      state: json['state'] ?? true,
    );
  }

  /// Convierte a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'cityName': cityName,
      'cityCode': cityCode,
      'cityCountryCode': cityCountryCode,
      'state': state,
    };
  }
}
