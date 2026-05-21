import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import '../../controllers/spells_controller.dart';
import '../../models/spell_model.dart';
import '../../services/notification_service.dart';

class FavoriteSpellsView extends StatelessWidget {
  const FavoriteSpellsView({super.key});

  @override
  Widget build(BuildContext context) {
    // SpellsController might not be in Get if navigated directly, so use find or put
    final controller = Get.find<SpellsController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Spell'),
      ),
      body: Obx(() {
        if (controller.favoriteSpells.isEmpty) {
          return const Center(
            child: Text('Belum ada spell favorit.'),
          );
        }
        return ListView.builder(
          itemCount: controller.favoriteSpells.length,
          itemBuilder: (_, i) {
            final spell = controller.favoriteSpells[i];
            return _FavSpellTile(spell: spell, controller: controller);
          },
        );
      }),
    );
  }
}

class _FavSpellTile extends StatelessWidget {
  final SpellModel spell;
  final SpellsController controller;
  const _FavSpellTile({required this.spell, required this.controller});

  @override
  Widget build(BuildContext context) {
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
        icon: const Icon(Icons.delete, color: Colors.red),
        onPressed: () async {
          await controller.removeFromFavorite(spell);
          await NotificationService.showDeleteNotification(spell.spell);
        },
      ),
    );
  }
}
