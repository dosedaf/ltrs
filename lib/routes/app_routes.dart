import 'package:get/get.dart';
import '../views/login/login_view.dart';
import '../views/character/character_view.dart';
import '../views/character/character_detail_view.dart';
import '../views/spells/spells_view.dart';
import '../views/favorite/favorite_spells_view.dart';
import '../bindings/character_binding.dart';
import '../bindings/spells_binding.dart';

class AppRoutes {
  static const login = '/login';
  static const character = '/character';
  static const characterDetail = '/character-detail';
  static const spells = '/spells';
  static const favoriteSpells = '/favorite-spells';

  static final pages = [
    GetPage(name: login, page: () => LoginView()),
    GetPage(
      name: character,
      page: () => CharacterView(),
      binding: CharacterBinding(),
    ),
    GetPage(name: characterDetail, page: () => CharacterDetailView()),
    GetPage(
      name: spells,
      page: () => SpellsView(),
      binding: SpellsBinding(),
    ),
    GetPage(name: favoriteSpells, page: () => FavoriteSpellsView()),
  ];
}
