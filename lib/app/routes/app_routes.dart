import 'package:get/get.dart';
import 'package:user_city_app/modules/auth/pages/login_page.dart';
import 'package:user_city_app/modules/auth/pages/register_page.dart';
import 'package:user_city_app/modules/cities/bindings/city_binding.dart';
import 'package:user_city_app/modules/cities/pages/city_form_page.dart';
import 'package:user_city_app/modules/cities/pages/city_list_page.dart';
import 'package:user_city_app/modules/users/bindings/user_binding.dart';
import 'package:user_city_app/modules/users/pages/user_form_page.dart';
import 'package:user_city_app/modules/users/pages/user_list_page.dart';

/// Clase que define todas las rutas de la aplicación
class AppRoutes {
  // Rutas de autenticación
  static const String login = '/login';
  static const String register = '/register';

  // Rutas de usuarios
  static const String userList = '/users';
  static const String userForm = '/users/form';

  // Rutas de ciudades
  static const String cityList = '/cities';
  static const String cityForm = '/cities/form';

  /// Retorna la lista de rutas disponibles
  static final routes = [
    GetPage(
      name: login,
      page: () => const LoginPage(),
      transition: Transition.fade,
    ),
    GetPage(
      name: register,
      page: () => const RegisterPage(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: userList,
      page: () => const UserListPage(),
      binding: UserBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: userForm,
      page: () => const UserFormPage(),
      binding: UserBinding(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: cityList,
      page: () => const CityListPage(),
      binding: CityBinding(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: cityForm,
      page: () => const CityFormPage(),
      binding: CityBinding(),
      transition: Transition.rightToLeft,
    ),
  ];
}
