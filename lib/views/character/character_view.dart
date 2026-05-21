import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/character_controller.dart';
import '../../models/character_model.dart';
import '../../routes/app_routes.dart';

class CharacterView extends StatelessWidget {
  const CharacterView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CharacterController>();
    final authController = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Harry Potter Characters'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: authController.logout,
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.errorMessage.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(controller.errorMessage.value),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: controller.fetchCharacters,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          itemCount: controller.characters.length,
          itemBuilder: (_, i) {
            final char = controller.characters[i];
            return _CharacterTile(character: char);
          },
        );
      }),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {
          if (index == 1) Get.toNamed(AppRoutes.spells);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Characters',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_fix_high),
            label: 'Spells',
          ),
        ],
      ),
    );
  }
}

class _CharacterTile extends StatelessWidget {
  final CharacterModel character;
  const _CharacterTile({required this.character});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: character.image.isNotEmpty
          ? CircleAvatar(
              backgroundImage: NetworkImage(character.image),
              onBackgroundImageError: (_, __) {},
            )
          : const CircleAvatar(child: Icon(Icons.person)),
      title: Text(character.fullName),
      subtitle: Text(character.interpretedBy),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Get.toNamed(
        AppRoutes.characterDetail,
        arguments: character,
      ),
    );
  }
}
