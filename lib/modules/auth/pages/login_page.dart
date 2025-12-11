import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_city_app/app/config/app_theme.dart';
import 'package:user_city_app/app/widgets/custom_button.dart';
import 'package:user_city_app/app/widgets/custom_input.dart';
import 'package:user_city_app/modules/auth/controllers/login_controller.dart';

/// Página de login
/// Permite a los usuarios iniciar sesión con email y contraseña
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<LoginController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Iniciar Sesión'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppPadding.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: HeightSizeBox.lg),

            // Título
            Text(
              'Bienvenido',
              style: Theme.of(context).textTheme.displaySmall,
            ),
            SizedBox(height: HeightSizeBox.xs),
            Text(
              'Ingresa tus credenciales para continuar',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            SizedBox(height: HeightSizeBox.xxl),

            // Campo Email
            Obx(
              () => CustomInput(
                label: 'Email',
                hint: 'ejemplo@correo.com',
                controller: TextEditingController(text: controller.email.value),
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Icons.email,
                onChanged: (value) => controller.email.value = value,
              ),
            ),
            SizedBox(height: HeightSizeBox.lg),

            // Campo Contraseña
            Obx(
              () => CustomInput(
                label: 'Contraseña',
                hint: 'Ingresa tu contraseña',
                controller:
                    TextEditingController(text: controller.password.value),
                isPassword: true,
                onChanged: (value) => controller.password.value = value,
              ),
            ),
            SizedBox(height: HeightSizeBox.xxl),

            // Botón Login
            Obx(
              () => CustomButton(
                text: 'Iniciar Sesión',
                onPressed: controller.login,
                isLoading: controller.isLoading.value,
              ),
            ),
            SizedBox(height: HeightSizeBox.lg),

            // Link a Registro
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '¿No tienes cuenta? ',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                GestureDetector(
                  onTap: () => Get.toNamed('/register'),
                  child: Text(
                    'Regístrate',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
