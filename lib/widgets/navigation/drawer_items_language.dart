import 'package:uniq/language/language_controller.dart';
import 'package:uniq/language/language_drop_down.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/basic_screen_imports.dart';

class DrawerItemsLanguage extends StatelessWidget {
  final String iconPath;
  final String text;
  final VoidCallback onTap;

  const DrawerItemsLanguage({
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
              child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(7.0),
                  child: Icon(
                    Icons.language,
                    size: Dimensions.heightSize * 1.35,
                    color: CustomColor.whiteColor,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 2,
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
            Expanded(
              flex: 1,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: ChangeLanguageWidget(isHome: true),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
