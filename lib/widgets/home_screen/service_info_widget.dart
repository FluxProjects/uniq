import '../../utils/basic_screen_imports.dart';

class ServiceInfoWidget extends StatelessWidget {
  const ServiceInfoWidget({
    super.key,
    required this.image,
    required this.parlourName,
    required this.name,
    required this.timeLength,
    this.onTap,
    required this.address,
  });
  final String image, parlourName, name, timeLength, address;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: Dimensions.heightSize * 0.2),
      decoration: BoxDecoration(
        color: CustomColor.drawerColor,
        borderRadius: BorderRadius.circular(Dimensions.radius),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: crossStart,
              children: [
                _imageWidget(context),
                horizontalSpace(Dimensions.widthSize),
                Column(
                  mainAxisAlignment: mainStart,
                  children: [
                    _infoWidget(context),
                    verticalSpace(Dimensions.heightSize),
                    _buttonWidget(context),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Container _imageWidget(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(Dimensions.radius)),
        image: DecorationImage(image: NetworkImage(image), fit: BoxFit.cover),
      ),
      height: MediaQuery.sizeOf(context).height * 0.24,
      width: MediaQuery.sizeOf(context).width * 0.4,
    );
  }

  SizedBox _infoWidget(BuildContext context) {
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.2,
      child: Column(
        crossAxisAlignment: crossStart,
        mainAxisAlignment: mainSpaceBet,
        children: [
          SizedBox(
            width: Dimensions.widthSize * 15,
            child: TitleHeading2Widget(
              text: parlourName,
              maxLines: 2,
              textOverflow: TextOverflow.ellipsis,
            ),
          ),
          verticalSpace(Dimensions.heightSize * 0.3),
          SizedBox(
            width: Dimensions.widthSize * 15,
            child: TitleHeading4Widget(
              text: name,
              maxLines: 1,
              textOverflow: TextOverflow.ellipsis,
            ),
          ),
          verticalSpace(Dimensions.heightSize * 0.3),
          TitleHeading4Widget(text: timeLength, maxLines: 1),
          verticalSpace(Dimensions.heightSize * 0.3),
          SizedBox(
            width: Dimensions.widthSize * 15,
            child: TitleHeading4Widget(
              text: address,
              maxLines: 2,
              textOverflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  InkWell _buttonWidget(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: MediaQuery.sizeOf(context).width * 0.45,
        decoration: BoxDecoration(
          color: CustomColor.primaryLightColor,
          borderRadius: BorderRadius.all(Radius.circular(Dimensions.radius)),
        ),
        child: TitleHeading4Widget(
          textAlign: TextAlign.center,
          padding: const EdgeInsets.all(10),
          text: Strings.getService.tr,
        ),
      ),
    );
  }
}
