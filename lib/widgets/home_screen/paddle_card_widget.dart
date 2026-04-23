import '../../utils/basic_screen_imports.dart';

class PaddleCardWidget extends StatelessWidget {
  const PaddleCardWidget({
    super.key,
    required this.image,
    required this.paddleName,
    required this.speciality,
    required this.rating,
    required this.distance,
    this.onTap,
  });

  final String image, paddleName, speciality, rating, distance;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: Dimensions.marginSizeVertical),
        decoration: BoxDecoration(
          color: CustomColor.blackColor,
          borderRadius: BorderRadius.circular(Dimensions.radius * 1.5),
          border: Border.all(
            color: CustomColor.primaryLightColor.withOpacity(0.4),
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _imageWidget(context),
            Padding(
              padding: EdgeInsets.all(Dimensions.paddingSize * 0.5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TitleHeading2Widget(
                    text: paddleName,
                    color: CustomColor.primaryLightColor,
                    fontWeight: FontWeight.bold,
                  ),
                  verticalSpace(Dimensions.heightSize * 0.4),
                  Row(
                    children: [
                      Icon(
                        Icons.star,
                        color: CustomColor.primaryLightColor,
                        size: Dimensions.iconSizeSmall,
                      ),
                      horizontalSpace(Dimensions.widthSize * 0.4),
                      TitleHeading4Widget(
                        text: rating,
                        color: CustomColor.whiteColor,
                        fontWeight: FontWeight.bold,
                      ),
                      horizontalSpace(Dimensions.widthSize * 2),
                      Flexible(
                        child: TitleHeading4Widget(
                          text: distance,
                          color: CustomColor.whiteColor.withOpacity(0.6),
                          fontSize: Dimensions.headingTextSize5,
                          maxLines: 1,
                          textOverflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  verticalSpace(Dimensions.heightSize * 0.6),
                  _buildTags(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _imageWidget(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height * 0.15,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(Dimensions.radius * 1.5),
        ),
        image: DecorationImage(image: NetworkImage(image), fit: BoxFit.cover),
      ),
    );
  }

  Widget _buildTags() {
    final tags = speciality.split(',').take(3).toList();
    return Row(
      children: tags.map((tag) {
        return Flexible(
          child: Container(
            margin: EdgeInsets.only(right: Dimensions.widthSize),
            padding: EdgeInsets.symmetric(
              horizontal: Dimensions.paddingSize * 0.6,
              vertical: Dimensions.paddingSize * 0.2,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Dimensions.radius * 2),
              border: Border.all(
                color: CustomColor.primaryLightColor.withOpacity(0.6),
                width: 1,
              ),
            ),
            child: TitleHeading5Widget(
              text: tag.trim(),
              color: CustomColor.primaryLightColor,
              fontSize: Dimensions.headingTextSize6,
              maxLines: 1,
              textOverflow: TextOverflow.ellipsis,
            ),
          ),
        );
      }).toList(),
    );
  }
}

