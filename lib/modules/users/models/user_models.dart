/// Modelo para la solicitud de crear usuario
class UserRequest {
  final String userEmail;
  final String userPassword;
  final String userFullName;
  final String userLastName;
  final int userCity;
  final String? userPhone;
  final String? userPhoneEmergency;
  final String? userEmailEmergency;
  final String? userImageProfile;
  final bool userReceiveNotifications;
  final bool userMuteNotifications;
  final int userCurrentRole;

  UserRequest({
    required this.userEmail,
    required this.userPassword,
    required this.userFullName,
    required this.userLastName,
    required this.userCity,
    this.userPhone,
    this.userPhoneEmergency,
    this.userEmailEmergency,
    this.userImageProfile,
    this.userReceiveNotifications = true,
    this.userMuteNotifications = true,
    this.userCurrentRole = 1,
  });

  /// Convierte el modelo a JSON
  Map<String, dynamic> toJson() {
    return {
      'userEmail': userEmail,
      'userPassword': userPassword,
      'userFullName': userFullName,
      'userLastName': userLastName,
      'userCity': userCity,
      if (userPhone != null) 'userPhone': userPhone,
      if (userPhoneEmergency != null) 'userPhoneEmergency': userPhoneEmergency,
      if (userEmailEmergency != null) 'userEmailEmergency': userEmailEmergency,
      if (userImageProfile != null) 'userImageProfile': userImageProfile,
      'userReceiveNotifications': userReceiveNotifications,
      'userMuteNotifications': userMuteNotifications,
      'userCurrentRole': userCurrentRole,
    };
  }
}

/// Modelo para actualizar usuario
class UserUpdateRequest {
  final String? userEmail;
  final String? userFullName;
  final String? userLastName;
  final int? userCity;
  final String? userPhone;
  final String? userPhoneEmergency;
  final String? userEmailEmergency;
  final String? userImageProfile;
  final bool? userReceiveNotifications;
  final bool? userMuteNotifications;

  UserUpdateRequest({
    this.userEmail,
    this.userFullName,
    this.userLastName,
    this.userCity,
    this.userPhone,
    this.userPhoneEmergency,
    this.userEmailEmergency,
    this.userImageProfile,
    this.userReceiveNotifications,
    this.userMuteNotifications,
  });

  /// Convierte el modelo a JSON (solo incluye campos no nulos)
  Map<String, dynamic> toJson() {
    return {
      if (userEmail != null) 'userEmail': userEmail,
      if (userFullName != null) 'userFullName': userFullName,
      if (userLastName != null) 'userLastName': userLastName,
      if (userCity != null) 'userCity': userCity,
      if (userPhone != null) 'userPhone': userPhone,
      if (userPhoneEmergency != null) 'userPhoneEmergency': userPhoneEmergency,
      if (userEmailEmergency != null) 'userEmailEmergency': userEmailEmergency,
      if (userImageProfile != null) 'userImageProfile': userImageProfile,
      if (userReceiveNotifications != null)
        'userReceiveNotifications': userReceiveNotifications,
      if (userMuteNotifications != null)
        'userMuteNotifications': userMuteNotifications,
    };
  }
}

/// Modelo para la respuesta de usuario
class UserResponse {
  final int? id;
  final String userEmail;
  final String userFullName;
  final String userLastName;
  final int userCity;
  final String? userPhone;
  final String? userPhoneEmergency;
  final String? userEmailEmergency;
  final String? userImageProfile;
  final bool userReceiveNotifications;
  final bool userMuteNotifications;
  final int userCurrentRole;
  final String? userUuid;
  final bool state;
  final String? createdAt;
  final String? updatedAt;

  UserResponse({
    this.id,
    required this.userEmail,
    required this.userFullName,
    required this.userLastName,
    required this.userCity,
    this.userPhone,
    this.userPhoneEmergency,
    this.userEmailEmergency,
    this.userImageProfile,
    this.userReceiveNotifications = true,
    this.userMuteNotifications = true,
    this.userCurrentRole = 1,
    this.userUuid,
    this.state = true,
    this.createdAt,
    this.updatedAt,
  });

  /// Crea una instancia desde JSON
  factory UserResponse.fromJson(Map<String, dynamic> json) {
    return UserResponse(
      id: json['id'],
      userEmail: json['userEmail'] ?? '',
      userFullName: json['userFullName'] ?? '',
      userLastName: json['userLastName'] ?? '',
      userCity: json['userCity'] ?? 0,
      userPhone: json['userPhone'],
      userPhoneEmergency: json['userPhoneEmergency'],
      userEmailEmergency: json['userEmailEmergency'],
      userImageProfile: json['userImageProfile'],
      userReceiveNotifications: json['userReceiveNotifications'] ?? true,
      userMuteNotifications: json['userMuteNotifications'] ?? true,
      userCurrentRole: json['userCurrentRole'] ?? 1,
      userUuid: json['userUuid'],
      state: json['state'] ?? true,
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }

  /// Convierte a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userEmail': userEmail,
      'userFullName': userFullName,
      'userLastName': userLastName,
      'userCity': userCity,
      'userPhone': userPhone,
      'userPhoneEmergency': userPhoneEmergency,
      'userEmailEmergency': userEmailEmergency,
      'userImageProfile': userImageProfile,
      'userReceiveNotifications': userReceiveNotifications,
      'userMuteNotifications': userMuteNotifications,
      'userCurrentRole': userCurrentRole,
      'userUuid': userUuid,
      'state': state,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}

/// Modelo para usuario en lista
class User {
  final int id;
  final String userEmail;
  final String userFullName;
  final String userLastName;
  final int userCity;
  final String? userPhone;
  final String? userImageProfile;
  final bool state;

  User({
    required this.id,
    required this.userEmail,
    required this.userFullName,
    required this.userLastName,
    required this.userCity,
    this.userPhone,
    this.userImageProfile,
    this.state = true,
  });

  /// Crea desde JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? 0,
      userEmail: json['userEmail'] ?? '',
      userFullName: json['userFullName'] ?? '',
      userLastName: json['userLastName'] ?? '',
      userCity: json['userCity'] ?? 0,
      userPhone: json['userPhone'],
      userImageProfile: json['userImageProfile'],
      state: json['state'] ?? true,
    );
  }

  /// Convierte a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userEmail': userEmail,
      'userFullName': userFullName,
      'userLastName': userLastName,
      'userCity': userCity,
      'userPhone': userPhone,
      'userImageProfile': userImageProfile,
      'state': state,
    };
  }
}
