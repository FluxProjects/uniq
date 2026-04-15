import '../utils/basic_screen_imports.dart';

class NoDataFoundWidget extends StatelessWidget {
  const NoDataFoundWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: TitleHeading3Widget(
        text: Strings.noDataFound.tr,
        color: CustomColor.primaryLightColor.withValues(alpha: 0.70),
        fontWeight: FontWeight.w300,
        letterSpacing: 2.0,
      ),
    );
  }
}
