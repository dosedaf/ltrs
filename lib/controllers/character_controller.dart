import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../models/character_model.dart';

class CharacterController extends GetxController {
  final characters = <CharacterModel>[].obs;
  final isLoading = true.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCharacters();
  }

  Future<void> fetchCharacters() async {
    try {
      isLoading(true);
      errorMessage('');
      final response = await http.get(
        Uri.parse('https://potterapi-fedeperin.vercel.app/en/characters'),
      );
      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        characters.value =
            data.map((e) => CharacterModel.fromJson(e)).toList();
      } else {
        errorMessage('Gagal memuat data. Status: ${response.statusCode}');
      }
    } catch (e) {
      errorMessage('Error: $e');
    } finally {
      isLoading(false);
    }
  }
}
