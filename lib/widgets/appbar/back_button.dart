import '../../utils/basic_widget_imports.dart';

class BackButtonWidget extends StatelessWidget {
  const BackButtonWidget({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: Container(
        height: 40.h,
        width: 50.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: CustomColor.primaryLightColor,
        ),
        child: Row(
          children: [
            SizedBox(width: 14.w),
            Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
              size: Dimensions.iconSizeDefault * 0.9,
            ),
          ],
        ),
      ),
    );
  }
}
