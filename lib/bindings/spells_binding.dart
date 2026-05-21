import 'package:get/get.dart';
import '../controllers/spells_controller.dart';

class SpellsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SpellsController());
  }
}
