import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/character_model.dart';

class CharacterDetailView extends StatelessWidget {
  const CharacterDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final CharacterModel char = Get.arguments;

    return Scaffold(
      appBar: AppBar(
        title: Text(char.fullName),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (char.image.isNotEmpty)
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    char.image,
                    height: 220,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.person, size: 100),
                  ),
                ),
              ),
            const SizedBox(height: 20),
            _InfoRow('Full Name', char.fullName),
            _InfoRow('Nickname', char.nickname),
            _InfoRow('Interpreted By', char.interpretedBy),
            _InfoRow('Hogwarts House',
                char.hogwartsHouse.isNotEmpty ? char.hogwartsHouse.join(', ') : '-'),
            _InfoRow('Birthdate', char.birthdate.toString()),
            _InfoRow(
                'Children',
                char.children.isNotEmpty
                    ? char.children.join(', ')
                    : 'None'),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const Text(': '),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
