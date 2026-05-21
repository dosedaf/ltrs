import 'dart:convert';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;
import '../models/spell_model.dart';

class SpellsController extends GetxController {
  final spells = <SpellModel>[].obs;
  final favoriteSpells = <SpellModel>[].obs;
  final isLoading = true.obs;
  final errorMessage = ''.obs;

  late Box<SpellModel> _box;

  @override
  void onInit() {
    super.onInit();
    _box = Hive.box<SpellModel>('favoriteSpells');
    _loadFavorites();
    fetchSpells();
  }

  void _loadFavorites() {
    favoriteSpells.value = _box.values.toList();
  }

  bool isFavorite(int index) {
    return _box.containsKey(index);
  }

  Future<void> toggleFavorite(SpellModel spell) async {
    if (_box.containsKey(spell.index)) {
      await _box.delete(spell.index);
      Get.snackbar(
        'Removed!',
        'Accio removed from the fav list!',
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
        snackPosition: SnackPosition.TOP,
      );
    } else {
      await _box.put(spell.index, spell);
      Get.snackbar(
        'Add!',
        'Accio successfully added to the fav list!',
        backgroundColor: Get.theme.colorScheme.primary,
        colorText: Get.theme.colorScheme.onPrimary,
        snackPosition: SnackPosition.TOP,
      );
    }
    _loadFavorites();
    spells.refresh();
  }

  Future<void> removeFromFavorite(SpellModel spell) async {
    await _box.delete(spell.index);
    _loadFavorites();
    spells.refresh();
  }

  Future<void> fetchSpells() async {
    try {
      isLoading(true);
      errorMessage('');
      final response = await http.get(
        Uri.parse('https://potterapi-fedeperin.vercel.app/en/spells'),
      );
      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        spells.value = data.map((e) => SpellModel.fromJson(e)).toList();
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
