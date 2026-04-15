import '../../utils/basic_screen_imports.dart';

class GradientBackgroundWidget extends StatelessWidget {
  final Widget child;
  final String? backgroundImage;
  const GradientBackgroundWidget({
    super.key,
    required this.child,
    this.backgroundImage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height,
      decoration: BoxDecoration(
        image: backgroundImage != null
            ? DecorationImage(
                image: AssetImage(backgroundImage!),
                fit: BoxFit.cover,
              )
            : null,
        gradient: const LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            CustomColor.blackColor,
            CustomColor.gradientBlackColor,
            CustomColor.gradientBlackColor,
            CustomColor.gradientBlackColor,
          ],
        ),
      ),
      child: child,
    );
  }
}
