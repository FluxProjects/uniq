import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/custom_color.dart';
import '../../utils/dimensions.dart';
import '../others/custom_back_button.dart';

// custom appbar
class PrimaryAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PrimaryAppBar({
    super.key,
    this.appBar,
    required this.title,
    this.backgroundColor,
    this.elevation,
    required this.autoLeading,
    this.appbarColor,
    this.action,
    this.leading,
    this.bottom,
    this.toolbarHeight,
    this.appbarSize,
    this.centerTitle,
  });

  final Widget title;
  final AppBar? appBar;
  final Color? backgroundColor;
  final double? elevation;
  final List<Widget>? action;
  final Widget? leading;
  final bool autoLeading;
  final PreferredSizeWidget? bottom;
  final double? toolbarHeight;
  final double? appbarSize;
  final Color? appbarColor;
  final bool? centerTitle;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: centerTitle ?? true,
      title: title,
      actions: action,
      leading:
          leading ??
          (autoLeading ? CustomBackButton(onTap: () => Get.back()) : null),
      bottom: bottom,
      elevation: elevation ?? 0,
      toolbarHeight: toolbarHeight,
      backgroundColor: backgroundColor ?? Colors.transparent,
      automaticallyImplyLeading: false,
      scrolledUnderElevation: 0,
      iconTheme: IconThemeData(color: CustomColor.primaryLightColor, size: 24),
    );
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(appbarSize ?? Dimensions.appBarHeight);
}
