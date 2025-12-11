import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_city_app/app/config/app_theme.dart';
import 'package:user_city_app/app/widgets/custom_button.dart';
import 'package:user_city_app/app/widgets/custom_input.dart';
import 'package:user_city_app/modules/users/controllers/user_controller.dart';

/// Página para crear y editar usuarios
class UserFormPage extends StatelessWidget {
  const UserFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<UserController>();
    final isEdit = controller.selectedUser.value != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Editar Usuario' : 'Crear Usuario'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppPadding.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: HeightSizeBox.md),

            // Campo Email
            Obx(
              () => CustomInput(
                label: 'Email',
                hint: 'ejemplo@correo.com',
                controller: TextEditingController(text: controller.userEmail.value),
                keyboardType: TextInputType.emailAddress,
                onChanged: (value) => controller.userEmail.value = value,
              ),
            ),
            SizedBox(height: HeightSizeBox.lg),

            // Campo Contraseña
            Obx(
              () => CustomInput(
                label: 'Contraseña',
                hint: 'Ingresa contraseña',
                controller:
                    TextEditingController(text: controller.userPassword.value),
                isPassword: true,
                onChanged: (value) => controller.userPassword.value = value,
              ),
            ),
            SizedBox(height: HeightSizeBox.lg),

            // Campo Nombre Completo
            Obx(
              () => CustomInput(
                label: 'Nombre Completo',
                hint: 'Tu nombre completo',
                controller: TextEditingController(text: controller.userFullName.value),
                onChanged: (value) => controller.userFullName.value = value,
              ),
            ),
            SizedBox(height: HeightSizeBox.lg),

            // Campo Apellido
            Obx(
              () => CustomInput(
                label: 'Apellido',
                hint: 'Tu apellido',
                controller: TextEditingController(text: controller.userLastName.value),
                onChanged: (value) => controller.userLastName.value = value,
              ),
            ),
            SizedBox(height: HeightSizeBox.lg),

            // Campo Teléfono
            Obx(
              () => CustomInput(
                label: 'Teléfono',
                hint: '+1234567890',
                controller: TextEditingController(text: controller.userPhone.value),
                keyboardType: TextInputType.phone,
                onChanged: (value) => controller.userPhone.value = value,
              ),
            ),
            SizedBox(height: HeightSizeBox.lg),

            // Campo Ciudad
            Obx(
              () => DropdownButtonFormField<int>(
                initialValue: controller.userCity.value,
                decoration: InputDecoration(
                  labelText: 'Ciudad',
                  filled: true,
                  fillColor: AppColors.surfaceVariant,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    borderSide: const BorderSide(color: AppColors.divider),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    borderSide: const BorderSide(color: AppColors.divider),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    borderSide: const BorderSide(
                      color: AppColors.primary,
                      width: 2,
                    ),
                  ),
                ),
                items: [
                  const DropdownMenuItem<int>(
                    value: null,
                    child: Text('Selecciona una ciudad'),
                  ),
                  // Aquí irían las ciudades obtenidas del CityController
                  // Ejemplo:
                  // ...Get.find<CityController>().cities.map((city) =>
                  //   DropdownMenuItem<int>(
                  //     value: city.id,
                  //     child: Text(city.name),
                  //   ),
                  // ).toList(),
                ],
                onChanged: (value) => controller.userCity.value = value,
              ),
            ),
            SizedBox(height: HeightSizeBox.xxl),

            // Botón Guardar
            Obx(
              () => CustomButton(
                text: isEdit ? 'Actualizar Usuario' : 'Crear Usuario',
                onPressed: () {
                  if (isEdit) {
                    controller.updateUser(controller.selectedUser.value!.id);
                  } else {
                    controller.createUser();
                  }
                },
                isLoading: controller.isLoading.value,
              ),
            ),
            SizedBox(height: HeightSizeBox.lg),

            // Botón Cancelar
            CustomButton(
              text: 'Cancelar',
              onPressed: () {
                controller.clearForm();
                Get.back();
              },
              backgroundColor: AppColors.surfaceVariant,
              textColor: AppColors.textPrimary,
            ),
          ],
        ),
      ),
    );
  }
}
