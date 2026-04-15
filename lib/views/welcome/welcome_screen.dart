import 'package:uniq/views/welcome/welcome_screen_mobile.dart';

import '../../controller/profile/welcome_screen_controller.dart';
import '../../utils/basic_screen_imports.dart';
import '../../utils/responsive_layout.dart';

class WelcomeScreen extends StatelessWidget {
  WelcomeScreen({super.key});

  final controller = Get.put(WelcomeScreenController());

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(mobileScaffold: WelcomeScreenMobile());
  }
}
