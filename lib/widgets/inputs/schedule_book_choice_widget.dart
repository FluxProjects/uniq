import '../../controller/navigation/home/home_screen_controller.dart';
import '../../utils/basic_screen_imports.dart';

class ScheduleBookChoiceWidget extends StatelessWidget {
  final String primaryText;
  final String secondaryText;
  final TextAlign? textAlign;
  final FontWeight? fontWeight;
  final double? fontSize;
  final VoidCallback onTap;
  final Color? textColor;
  final Color containerColor;
  final Color borderColor;
  final controller = Get.put(HomeScreenController());

  ScheduleBookChoiceWidget({
    super.key,
    required this.primaryText,
    this.textAlign,
    this.fontWeight,
    this.fontSize,
    required this.onTap,
    this.textColor,
    required this.containerColor,
    required this.borderColor,
    required this.secondaryText,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(right: Dimensions.paddingSize * .20),
        padding: EdgeInsets.symmetric(
          vertical: Dimensions.paddingSize * .25,
          horizontal: Dimensions.paddingSize * .50,
        ),
        decoration: BoxDecoration(
          color: containerColor,
          borderRadius: BorderRadius.circular(Dimensions.radius * 2),
          border: Border.all(width: 1.2, color: borderColor),
        ),
        child: Row(
          mainAxisSize: mainMin,
          children: [
            Flexible(
              child: Text(
                primaryText,
                style: CustomStyle.darkHeading4TextStyle.copyWith(
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            horizontalSpace(Dimensions.widthSize),
            Text(
              secondaryText,
              style: CustomStyle.darkHeading5TextStyle.copyWith(
                fontSize: fontSize,
                fontWeight: FontWeight.w600,
                color: CustomColor.primaryLightColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
