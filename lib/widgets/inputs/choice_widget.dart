import '../../controller/navigation/home/home_screen_controller.dart';
import '../../utils/basic_screen_imports.dart';

class ChoiceWidget extends StatelessWidget {
  final String text;
  final TextAlign? textAlign;
  final FontWeight? fontWeight;
  final double? fontSize;
  final VoidCallback onTap;
  final Color? textColor;
  final Color containerColor;
  final Color borderColor;
  final controller = Get.put(HomeScreenController());

  ChoiceWidget({
    super.key,
    required this.text,
    this.textAlign,
    this.fontWeight,
    this.fontSize,
    required this.onTap,
    this.textColor,
    required this.containerColor,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(right: Dimensions.paddingSize * .20),
        padding: EdgeInsets.symmetric(
          vertical: Dimensions.paddingSize * .20,
          horizontal: Dimensions.paddingSize * .50,
        ),
        decoration: BoxDecoration(
          color: containerColor,
          borderRadius: BorderRadius.circular(Dimensions.radius * 2),
          border: Border.all(width: 1.2, color: borderColor),
        ),
        child: Text(
          text,
          style: CustomStyle.darkHeading4TextStyle.copyWith(
            fontSize: fontSize,
            fontWeight: fontWeight,
            color: textColor,
          ),
        ),
      ),
    );
  }
}
