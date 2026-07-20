import 'package:get/get.dart';

class NavbarController extends GetxController {
  // Index 0 = Dashboard, 1 = Scanner, 2 = Profile
  var selectedIndex = 0.obs;

  void changeTabIndex(int index) {
    selectedIndex.value = index;
  }
}
