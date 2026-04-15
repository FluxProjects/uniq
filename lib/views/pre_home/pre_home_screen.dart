import '../../utils/basic_screen_imports.dart';
import '../../utils/responsive_layout.dart';
import 'pre_home_screen_mobile.dart';

class PreHomeScreen extends StatelessWidget {
  const PreHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(mobileScaffold: PreHomeScreenMobile());
  }
}
