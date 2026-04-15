import '../../../controller/navigation/home/home_screen_controller.dart';
import '../../../utils/basic_screen_imports.dart';
import '../../../utils/responsive_layout.dart';
import '../home/home_screen_mobile.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final controller = Get.put(HomeScreenController());

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(mobileScaffold: HomeScreenMobile());
  }
}
