import 'package:uniq/language/language_controller.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/basic_screen_imports.dart';
import '../others/custom_image_widget.dart';

class DrawerItems extends StatelessWidget {
  final String iconPath;
  final String text;
  final VoidCallback onTap;

  const DrawerItems({
    super.key,
    required this.text,
    required this.iconPath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      splashColor: Get.isDarkMode
          ? CustomColor.primaryDarkColor.withValues(alpha: .60)
          : CustomColor.primaryLightColor.withValues(alpha: .60),
      child: Container(
        margin: EdgeInsets.symmetric(vertical: Dimensions.paddingSize * .25),
        constraints: BoxConstraints(minHeight: Dimensions.heightSize * 2.5),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: CustomImageWidget(
                path: iconPath,
                height: Dimensions.heightSize * 2.2,
              ),
            ),
            Expanded(
              flex: 3,
              child: Obx(
                () => Get.find<LanguageController>().isLoading
                    ? const Text('')
                    : Text(
                        Get.find<LanguageController>().getTranslation(text),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.josefinSans(
                          fontWeight: FontWeight.w500,
                          fontSize: 16.sp,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
