import '../../utils/basic_screen_imports.dart';
import '../../views/dashboard/home/home_screen.dart';
import '../../views/dashboard/home/parlour_list/parlour_list_screen.dart';
import '../../views/dashboard/profile/profile_screen/profile_screen.dart';
import '../../views/dashboard/schedule/schedule_screen.dart';
import '../../views/pre_home/pre_home_screen.dart';

final btmController = Get.put(BottomNavBarController());

class _ParlourListScreenLazy extends StatelessWidget {
  const _ParlourListScreenLazy();
  @override
  Widget build(BuildContext context) => const ParlourListScreen();
}

class BottomNavBarController extends GetxController {
  final RxInt selectedIndex = 0.obs;
  @override
  void onInit() {
    if (Get.arguments != null && Get.arguments is int) {
      selectedIndex.value = Get.arguments;
    }
    super.onInit();
  }

  Widget getPage(int index) {
    switch (index) {
      case 0: return const PreHomeScreen();
      case 1: return _getParlourListScreen();
      case 2: return const ScheduleScreen();
      case 3: return const ProfileScreen();
      case 4: return HomeScreen();
      default: return const PreHomeScreen();
    }
  }

  Widget getHomePage(int index) {
    switch (index) {
      case 0: return const PreHomeScreen();
      case 1: return _getParlourListScreen();
      case 2: return const ScheduleScreen();
      case 3: return const ProfileScreen();
      default: return const PreHomeScreen();
    }
  }

  Widget _getParlourListScreen() {
    return _ParlourListScreenLazy();
  }

  void selectedPage(int index) {
    selectedIndex.value = index;
  }

  void switchToHomePage() {
    selectedIndex.value = 0;
  }
}
