import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/spells_controller.dart';
import '../../models/spell_model.dart';
import '../../routes/app_routes.dart';

class SpellsView extends StatelessWidget {
  const SpellsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SpellsController>();
    final authController = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Harry Potter Spells Gallery'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Get.toNamed(AppRoutes.favoriteSpells),
            tooltip: 'Favorite Spells',
          ),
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
                  onPressed: controller.fetchSpells,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          itemCount: controller.spells.length,
          itemBuilder: (_, i) {
            final spell = controller.spells[i];
            return _SpellTile(spell: spell, controller: controller);
          },
        );
      }),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) Get.back();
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

class _SpellTile extends StatelessWidget {
  final SpellModel spell;
  final SpellsController controller;
  const _SpellTile({required this.spell, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final fav = controller.isFavorite(spell.index);
      return ListTile(
        leading: spell.image.isNotEmpty
            ? CircleAvatar(
                backgroundImage: NetworkImage(spell.image),
                onBackgroundImageError: (_, __) {},
              )
            : const CircleAvatar(child: Icon(Icons.auto_fix_high)),
        title: Text(spell.spell),
        subtitle: Text(spell.use),
        trailing: IconButton(
          icon: Icon(
            fav ? Icons.favorite : Icons.favorite_border,
            color: fav ? Colors.red : null,
          ),
          onPressed: () => controller.toggleFavorite(spell),
        ),
      );
    });
  }
}
