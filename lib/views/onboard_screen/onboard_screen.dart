import '../../controller/profile/on_board_controller.dart';
import '../../utils/basic_screen_imports.dart';
import '../../utils/responsive_layout.dart';
import 'onboard_screen_mobile.dart';

class OnBoardScreen extends StatelessWidget {
  OnBoardScreen({super.key});

  final controller = Get.put(OnBoardScreenController());

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(mobileScaffold: OnBoardScreenMobile());
  }
}
