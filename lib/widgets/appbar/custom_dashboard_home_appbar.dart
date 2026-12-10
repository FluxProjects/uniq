import '../../utils/basic_screen_imports.dart';

class CustomDashboardHomeAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final Widget child;
  final String backgroundImage;
  final double appBarHeight;

  const CustomDashboardHomeAppBar({
    super.key,
    required this.appBarHeight,
    required this.child,
    required this.backgroundImage,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      automaticallyImplyLeading: false,

      flexibleSpace: PreferredSize(
        preferredSize: Size.fromHeight(appBarHeight),
        child: Container(
          constraints: BoxConstraints(minHeight: appBarHeight),
          height: appBarHeight,
          decoration: BoxDecoration(
            image: DecorationImage(
              fit: BoxFit.cover,
              opacity: 0.5,
              image: AssetImage(backgroundImage),
            ),
            color: CustomColor.blackColor,
            borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(Dimensions.radius * 1.5),
              bottomLeft: Radius.circular(Dimensions.radius * 1.5),
            ),
            border: Border(
              bottom: BorderSide(
                color: CustomColor.primaryLightColor.withOpacity(0.1),
                width: 1.0,
              ),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.only(top: Dimensions.paddingSize),
            child: child,
          ),
        ),
      ),
      backgroundColor: CustomColor.transparentColor,
      // bottom:
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(appBarHeight);
}
