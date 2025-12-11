import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_city_app/app/config/app_theme.dart';
import 'package:user_city_app/app/routes/app_routes.dart';
import 'package:user_city_app/modules/auth/bindings/app_binding.dart';

void main() {
  runApp(const MyApp());
}

/// Widget principal de la aplicación
/// Configura GetMaterialApp con temas, rutas y binding de dependencias
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'User City App',
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: ThemeMode.light,
      initialRoute: AppRoutes.login,
      initialBinding: AppBinding(),
      getPages: AppRoutes.routes,
      debugShowCheckedModeBanner: false,
      defaultTransition: Transition.fade,
    );
  }
}

