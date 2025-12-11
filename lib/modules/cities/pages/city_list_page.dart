import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_city_app/app/config/app_theme.dart';
import 'package:user_city_app/app/widgets/custom_button.dart';
import 'package:user_city_app/modules/cities/controllers/city_controller.dart';

/// Página para listar ciudades
/// Muestra todas las ciudades con opciones para editar y eliminar
class CityListPage extends StatelessWidget {
  const CityListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CityController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestión de Ciudades'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => Get.toNamed('/cities/form'),
          ),
        ],
      ),
      body: Obx(
        () {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.cities.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.location_city,
                    size: 64,
                    color: AppColors.textSecondary,
                  ),
                  SizedBox(height: HeightSizeBox.lg),
                  Text(
                    'No hay ciudades',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  SizedBox(height: HeightSizeBox.sm),
                  Text(
                    'Crea una nueva ciudad para comenzar',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  SizedBox(height: HeightSizeBox.xl),
                  CustomButton(
                    text: 'Crear Ciudad',
                    onPressed: () => Get.toNamed('/cities/form'),
                    width: 200,
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(AppPadding.lg),
            itemCount: controller.cities.length,
            itemBuilder: (context, index) {
              final city = controller.cities[index];
              return Card(
                margin: const EdgeInsets.only(bottom: AppPadding.lg),
                child: ListTile(
                  leading: Icon(
                    Icons.location_city,
                    color: AppColors.primary,
                  ),
                  title: Text(city.cityName),
                  subtitle: Text('${city.cityCode} - ${city.cityCountryCode}'),
                  trailing: PopupMenuButton(
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        child: const Text('Editar'),
                        onTap: () {
                          controller.loadCityToForm(city);
                          Get.toNamed('/cities/form');
                        },
                      ),
                      PopupMenuItem(
                        child: const Text('Eliminar'),
                        onTap: () {
                          Get.dialog(
                            AlertDialog(
                              title: const Text('Eliminar Ciudad'),
                              content: const Text(
                                '¿Estás seguro de que deseas eliminar esta ciudad?',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Get.back(),
                                  child: const Text('Cancelar'),
                                ),
                                TextButton(
                                  onPressed: () {
                                    controller.deleteCity(city.id);
                                    Get.back();
                                  },
                                  child: const Text('Eliminar'),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
