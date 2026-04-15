import 'package:flutter/material.dart';
import '../../utils/custom_color.dart';

class CustomBackButton extends StatelessWidget {
  const CustomBackButton({super.key, required this.onTap, this.color});
  final void Function()? onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(
        Icons.arrow_back_ios,
        color: color ?? CustomColor.primaryLightColor,
        size: 24,
      ),
    );
  }
}
