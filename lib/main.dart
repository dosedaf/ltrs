import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models/spell_model.dart';
import 'views/login/login_view.dart';
import 'views/character/character_view.dart';
import 'routes/app_routes.dart';
import 'bindings/initial_binding.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Init Hive
  await Hive.initFlutter();
  Hive.registerAdapter(SpellModelAdapter());
  await Hive.openBox<SpellModel>('favoriteSpells');

  // Init Notifications
  await NotificationService.init();

  // Cek session login
  final prefs = await SharedPreferences.getInstance();
  final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

  runApp(MyApp(isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Harry Potter App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      initialBinding: InitialBinding(),
      initialRoute: isLoggedIn ? AppRoutes.character : AppRoutes.login,
      getPages: AppRoutes.pages,
    );
  }
}
