import '../../utils/basic_screen_imports.dart';

class NotificationCardWidget extends StatelessWidget {
  const NotificationCardWidget({
    super.key,
    required this.title,
    required this.title2,
    required this.day,
    required this.month,
    required this.schedule,
    required this.status,
  });

  final String title, title2, day, month, schedule, status;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: Dimensions.heightSize * 0.8),
      padding: EdgeInsets.all(Dimensions.paddingSize * 0.6),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.7),
        borderRadius: BorderRadius.circular(Dimensions.radius * 1.5),
        border: Border.all(
          color: CustomColor.primaryLightColor.withOpacity(0.4),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Date block
          Container(
            width: 48,
            padding: EdgeInsets.symmetric(vertical: Dimensions.heightSize * 0.4),
            decoration: BoxDecoration(
              color: CustomColor.primaryLightColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(Dimensions.radius),
              border: Border.all(
                color: CustomColor.primaryLightColor.withOpacity(0.4),
                width: 1,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TitleHeading1Widget(
                  text: day,
                  fontWeight: FontWeight.bold,
                  color: CustomColor.primaryLightColor,
                  fontSize: Dimensions.headingTextSize2,
                  maxLines: 1,
                ),
                TitleHeading5Widget(
                  text: month,
                  fontWeight: FontWeight.w500,
                  color: CustomColor.primaryLightColor.withOpacity(0.8),
                  fontSize: Dimensions.headingTextSize6,
                ),
              ],
            ),
          ),
          horizontalSpace(Dimensions.widthSize * 1.2),
          // Main content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TitleHeading4Widget(
                  text: title,
                  fontWeight: FontWeight.bold,
                  color: CustomColor.whiteColor,
                  maxLines: 1,
                  textOverflow: TextOverflow.ellipsis,
                ),
                verticalSpace(Dimensions.heightSize * 0.25),
                TitleHeading5Widget(
                  text: title2,
                  maxLines: 1,
                  fontWeight: FontWeight.w500,
                  color: CustomColor.whiteColor.withOpacity(0.55),
                ),
                verticalSpace(Dimensions.heightSize * 0.25),
                Row(
                  children: [
                    Icon(
                      Icons.access_time,
                      size: 11,
                      color: CustomColor.primaryLightColor.withOpacity(0.7),
                    ),
                    horizontalSpace(Dimensions.widthSize * 0.4),
                    Flexible(
                      child: TitleHeading5Widget(
                        text: schedule,
                        maxLines: 1,
                        textOverflow: TextOverflow.ellipsis,
                        fontWeight: FontWeight.w400,
                        color: CustomColor.whiteColor.withOpacity(0.55),
                        fontSize: Dimensions.headingTextSize6,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          horizontalSpace(Dimensions.widthSize * 0.5),
          // Status badge
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 100.w),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: Dimensions.paddingSize * 0.4,
                vertical: Dimensions.heightSize * 0.25,
              ),
              decoration: BoxDecoration(
                color: CustomColor.primaryLightColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(Dimensions.radius * 2),
                border: Border.all(
                  color: CustomColor.primaryLightColor.withOpacity(0.5),
                  width: 1,
                ),
              ),
              child: TitleHeading5Widget(
                text: status,
                maxLines: 1,
                textOverflow: TextOverflow.ellipsis,
                fontWeight: FontWeight.w600,
                color: CustomColor.primaryLightColor,
                fontSize: Dimensions.headingTextSize6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
