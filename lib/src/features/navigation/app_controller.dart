import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class AppController extends GetxController {
  AppController({String initialName = 'Creator'})
    : displayName = initialName.obs;

  final selectedTab = 0.obs;
  final RxString displayName;
  final isGuest = true.obs;

  void selectTab(int index) => selectedTab.value = index;

  void updateDisplayName(String name) {
    final value = name.trim();
    if (value.isNotEmpty) {
      displayName.value = value;
      GetStorage().write('display_name', value);
    }
  }

  void setUser({required String name, required bool guest}) {
    displayName.value = name.isEmpty ? 'Creator' : name;
    isGuest.value = guest;
    GetStorage().write('display_name', displayName.value);
  }
}
