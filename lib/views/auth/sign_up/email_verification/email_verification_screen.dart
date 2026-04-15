import '../../../../controller/auth/sign_up/email_verification_controller.dart';
import '../../../../utils/basic_screen_imports.dart';
import '../../../../utils/responsive_layout.dart';
import 'email_verification_screen_mobile.dart';

class EmailVerificationScreen extends StatelessWidget {
  EmailVerificationScreen({super.key});

  final formKey = GlobalKey<FormState>();
  final controller = Get.put(EmailVerificationController());

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(mobileScaffold: EmailVerificationScreenMobile());
  }
}
