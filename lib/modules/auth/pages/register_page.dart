import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_city_app/app/config/app_theme.dart';
import 'package:user_city_app/app/widgets/custom_button.dart';
import 'package:user_city_app/app/widgets/custom_input.dart';
import 'package:user_city_app/modules/auth/controllers/register_controller.dart';

/// Página de registro
/// Permite a nuevos usuarios crear una cuenta
class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<RegisterController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registrarse'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppPadding.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: HeightSizeBox.md),

            // Título
            Text(
              'Crear Cuenta',
              style: Theme.of(context).textTheme.displaySmall,
            ),
            SizedBox(height: HeightSizeBox.xs),
            Text(
              'Completa los siguientes campos',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            SizedBox(height: HeightSizeBox.lg),

            // Campo Nombre (opcional)
            Obx(
              () => CustomInput(
                label: 'Nombre (opcional)',
                hint: 'Tu nombre completo',
                controller: TextEditingController(text: controller.name.value),
                onChanged: (value) => controller.name.value = value,
              ),
            ),
            SizedBox(height: HeightSizeBox.lg),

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
                hint: 'Mínimo 8 caracteres',
                controller:
                    TextEditingController(text: controller.password.value),
                isPassword: true,
                onChanged: (value) => controller.password.value = value,
              ),
            ),
            SizedBox(height: HeightSizeBox.lg),

            // Campo Confirmar Contraseña
            Obx(
              () => CustomInput(
                label: 'Confirmar Contraseña',
                hint: 'Repite tu contraseña',
                controller: TextEditingController(
                  text: controller.passwordConfirm.value,
                ),
                isPassword: true,
                onChanged: (value) => controller.passwordConfirm.value = value,
              ),
            ),
            SizedBox(height: HeightSizeBox.xxl),

            // Botón Registrar
            Obx(
              () => CustomButton(
                text: 'Registrarse',
                onPressed: controller.register,
                isLoading: controller.isLoading.value,
              ),
            ),
            SizedBox(height: HeightSizeBox.lg),

            // Link a Login
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '¿Ya tienes cuenta? ',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Text(
                    'Inicia sesión',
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
