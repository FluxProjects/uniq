import 'reset_password_screen_mobile.dart';
import 'package:flutter/material.dart';
import '../../../../utils/responsive_layout.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(mobileScaffold: ResetPasswordScreenMobile());
  }
}
