import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_city_app/app/config/app_theme.dart';
import 'package:user_city_app/app/widgets/custom_button.dart';
import 'package:user_city_app/app/widgets/custom_input.dart';
import 'package:user_city_app/modules/cities/controllers/city_controller.dart';

/// Página para crear y editar ciudades
class CityFormPage extends StatelessWidget {
  const CityFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CityController>();
    final isEdit = controller.selectedCity.value != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Editar Ciudad' : 'Crear Ciudad'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppPadding.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: HeightSizeBox.md),

            // Campo Nombre de Ciudad
            Obx(
              () => CustomInput(
                label: 'Nombre de la Ciudad',
                hint: 'Ej: Nueva York',
                controller: TextEditingController(text: controller.cityName.value),
                onChanged: (value) => controller.cityName.value = value,
                prefixIcon: Icons.location_city,
              ),
            ),
            SizedBox(height: HeightSizeBox.lg),

            // Campo Código de Ciudad
            Obx(
              () => CustomInput(
                label: 'Código de Ciudad',
                hint: 'Ej: NY',
                controller: TextEditingController(text: controller.cityCode.value),
                onChanged: (value) => controller.cityCode.value = value,
                prefixIcon: Icons.code,
              ),
            ),
            SizedBox(height: HeightSizeBox.lg),

            // Campo Código de País
            Obx(
              () => CustomInput(
                label: 'Código de País',
                hint: 'Ej: US',
                controller: TextEditingController(text: controller.cityCountryCode.value),
                onChanged: (value) => controller.cityCountryCode.value = value,
                prefixIcon: Icons.public,
              ),
            ),
            SizedBox(height: HeightSizeBox.xxl),

            // Botón Guardar
            Obx(
              () => CustomButton(
                text: isEdit ? 'Actualizar Ciudad' : 'Crear Ciudad',
                onPressed: () {
                  if (isEdit) {
                    controller.updateCity(controller.selectedCity.value!.id);
                  } else {
                    controller.createCity();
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
