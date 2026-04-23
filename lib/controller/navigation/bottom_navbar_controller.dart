import '../../utils/basic_screen_imports.dart';
import '../../views/dashboard/home/home_screen.dart';
import '../../views/dashboard/home/parlour_list/parlour_list_screen.dart';
import '../../views/dashboard/home/parlour_list/clinic_list_screen.dart';
import '../../views/dashboard/home/gym/gym_list_screen.dart';
import '../../views/dashboard/home/paddle/paddle_list_screen.dart';
import '../../views/dashboard/profile/profile_screen/profile_screen.dart';
import '../../views/dashboard/schedule/schedule_screen.dart';
import '../../views/pre_home/pre_home_screen.dart';

final btmController = Get.put(BottomNavBarController());

class _ParlourListScreenLazy extends StatelessWidget {
  const _ParlourListScreenLazy();
  @override
  Widget build(BuildContext context) => const ParlourListScreen();
}

class _ClinicListScreenLazy extends StatelessWidget {
  const _ClinicListScreenLazy();
  @override
  Widget build(BuildContext context) => const ClinicListScreen();
}

class _GymListScreenLazy extends StatelessWidget {
  const _GymListScreenLazy();
  @override
  Widget build(BuildContext context) => const GymListScreen();
}

class _PaddleListScreenLazy extends StatelessWidget {
  const _PaddleListScreenLazy();
  @override
  Widget build(BuildContext context) => const PaddleListScreen();
}

class BottomNavBarController extends GetxController {
  final RxInt selectedIndex = 0.obs;
  final RxString activeModule = 'SALON'.obs;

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
      case 1: return _getActiveSearchScreen();
      case 2: return const ScheduleScreen();
      case 3: return const ProfileScreen();
      case 4: return HomeScreen();
      default: return const PreHomeScreen();
    }
  }

  Widget getHomePage(int index) {
    switch (index) {
      case 0: return const PreHomeScreen();
      case 1: return _getActiveSearchScreen();
      case 2: return const ScheduleScreen();
      case 3: return const ProfileScreen();
      default: return const PreHomeScreen();
    }
  }

  Widget _getActiveSearchScreen() {
    switch (activeModule.value) {
      case 'CLINIC': return const _ClinicListScreenLazy();
      case 'GYM': return const _GymListScreenLazy();
      case 'PADDLE': return const _PaddleListScreenLazy();
      case 'SALON':
      default: return const _ParlourListScreenLazy();
    }
  }

  void selectedPage(int index) {
    selectedIndex.value = index;
  }

  void switchToHomePage() {
    selectedIndex.value = 0;
  }
}

