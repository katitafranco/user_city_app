import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_city_app/app/config/app_theme.dart';
import 'package:user_city_app/app/widgets/custom_button.dart';
import 'package:user_city_app/modules/users/controllers/user_controller.dart';

/// Página para listar usuarios
/// Muestra todos los usuarios con opciones para editar y eliminar
class UserListPage extends StatelessWidget {
  const UserListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<UserController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestión de Usuarios'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => Get.toNamed('/users/form'),
          ),
        ],
      ),
      body: Obx(
        () {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.users.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.people,
                    size: 64,
                    color: AppColors.textSecondary,
                  ),
                  SizedBox(height: HeightSizeBox.lg),
                  Text(
                    'No hay usuarios',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  SizedBox(height: HeightSizeBox.sm),
                  Text(
                    'Crea un nuevo usuario para comenzar',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  SizedBox(height: HeightSizeBox.xl),
                  CustomButton(
                    text: 'Crear Usuario',
                    onPressed: () => Get.toNamed('/users/form'),
                    width: 200,
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(AppPadding.lg),
            itemCount: controller.users.length,
            itemBuilder: (context, index) {
              final user = controller.users[index];
              return Card(
                margin: const EdgeInsets.only(bottom: AppPadding.lg),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text(user.userEmail[0].toUpperCase()),
                  ),
                  title: Text(user.userFullName),
                  subtitle: Text(user.userEmail),
                  trailing: PopupMenuButton(
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        child: const Text('Editar'),
                        onTap: () {
                          controller.loadUserToForm(user);
                          Get.toNamed('/users/form');
                        },
                      ),
                      PopupMenuItem(
                        child: const Text('Eliminar'),
                        onTap: () {
                          Get.dialog(
                            AlertDialog(
                              title: const Text('Eliminar Usuario'),
                              content: const Text(
                                '¿Estás seguro de que deseas eliminar este usuario?',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Get.back(),
                                  child: const Text('Cancelar'),
                                ),
                                TextButton(
                                  onPressed: () {
                                    controller.deleteUser(user.id);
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
