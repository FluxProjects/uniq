import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/others/custom_back_button.dart';
import '../../../../controller/navigation/home/style_recommender_controller.dart';

class StyleRecommenderScreen extends StatelessWidget {
  StyleRecommenderScreen({super.key});

  final controller = Get.put(StyleRecommenderController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.blackColor,
      appBar: PrimaryAppBar(
        appBar: AppBar(),
        title: TitleHeading2Widget(
          text: controller.viewingHistory.value
              ? 'Style History'
              : 'Style Recommender',
          fontWeight: FontWeight.bold,
          color: CustomColor.primaryLightColor,
          maxLines: 1,
          textOverflow: TextOverflow.ellipsis,
        ),
        backgroundColor: CustomColor.transparentColor,
        elevation: 0,
        autoLeading: false,
        leading: CustomBackButton(
          onTap: () {
            if (controller.viewingHistory.value) {
              controller.viewingHistory.value = false;
            } else {
              Get.back();
            }
          },
        ),
        action: [
          Obx(() {
            if (controller.viewingHistory.value) {
              return controller.history.isNotEmpty
                  ? IconButton(
                      onPressed: () => _confirmClearHistory(context),
                      icon: Icon(
                        Icons.delete_sweep,
                        color: CustomColor.primaryLightColor,
                      ),
                    )
                  : const SizedBox.shrink();
            } else {
              return IconButton(
                onPressed: () => controller.viewingHistory.value = true,
                icon: Icon(Icons.history, color: CustomColor.primaryLightColor),
              );
            }
          }),
          horizontalSpace(Dimensions.widthSize),
        ],
        appbarColor: CustomColor.transparentColor,
      ),
      body: SafeArea(
        child: Obx(() {
          return Column(
            children: [
              verticalSpace(Dimensions.heightSize),
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8.w,
                    vertical: Dimensions.paddingSize,
                  ),
                  child: controller.viewingHistory.value
                      ? _buildHistoryViewContent(context)
                      : _buildMainContent(context),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildMainContent(BuildContext context) {
    return Obx(() {
      if (controller.recommendations.isEmpty) {
        return _buildSelectionView(context);
      } else {
        return _buildResultsView(context);
      }
    });
  }

  Widget _buildSelectionView(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Hero Image
        Container(
          height: 180.h,
          width: double.infinity,
          margin: EdgeInsets.only(bottom: 20.h),
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(
              color: CustomColor.primaryLightColor.withOpacity(0.15),
            ),
            image: const DecorationImage(
              image: NetworkImage(
                'https://api.a0.dev/assets/image?text=elegant woman with perfect hairstyle in luxury salon professional lighting high fashion magazine quality soft bokeh background&aspect=16:9',
              ),
              fit: BoxFit.cover,
            ),
          ),
        ),

        // Instruction Card
        Container(
          padding: EdgeInsets.all(16.r),
          margin: EdgeInsets.only(bottom: 24.h),
          decoration: BoxDecoration(
            color: CustomColor.primaryLightColor.withOpacity(0.08),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: CustomColor.primaryLightColor.withOpacity(0.2),
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.lightbulb,
                size: 24.sp,
                color: CustomColor.primaryLightColor,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  'Our AI analyzes your hair type and face shape to recommend personalized hairstyles that will enhance your natural beauty.',
                  style: TextStyle(
                    color: CustomColor.cardLightTextColor,
                    fontSize: 14.sp,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),

        Text(
          'Find Your Perfect Hairstyle',
          style: TextStyle(
            color: CustomColor.whiteColor,
            fontSize: 22.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          'Select your hair attributes and face shape',
          style: TextStyle(
            color: CustomColor.cardLightTextColor,
            fontSize: 14.sp,
          ),
        ),
        SizedBox(height: 20.h),

        // Hair Length Section
        _sectionTitle(Icons.content_cut, 'Hair Length'),
        _buildAttributeGrid(controller.hairLengths, controller.selectedLength),

        // Hair Texture Section
        _sectionTitle(Icons.waves, 'Hair Texture'),
        _buildAttributeGrid(
          controller.hairTextures,
          controller.selectedTexture,
        ),

        // Face Shape Section
        _sectionTitle(Icons.face, 'Face Shape'),
        _buildAttributeGrid(controller.faceShapes, controller.selectedShape),

        SizedBox(height: 30.h),

        // Generate Button
        Obx(() {
          final isGenerating = controller.isGenerating.value;
          return PrimaryButton(
            title: isGenerating ? 'Generating...' : 'Generate Styles',
            onPressed: isGenerating ? () {} : controller.generateStyles,
            borderColor: CustomColor.primaryLightColor,
            buttonColor: CustomColor.primaryLightColor,
            buttonTextColor: CustomColor.blackColor,
          );
        }),
      ],
    );
  }

  Widget _buildResultsView(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Results Header
        Container(
          margin: EdgeInsets.only(bottom: 20.h),
          padding: EdgeInsets.only(bottom: 16.h),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: CustomColor.primaryLightColor.withOpacity(0.1),
              ),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Your Perfect Hairstyles',
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w700,
                  color: CustomColor.whiteColor,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                'Personalized recommendations based on your ${controller.selectedLength.value} ${controller.selectedTexture.value} hair and ${controller.selectedShape.value} face shape',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: CustomColor.cardLightTextColor,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),

        // Style Cards
        ...controller.recommendations.map((rec) => _buildStyleCard(rec)),

        SizedBox(height: 20.h),

        // Action Buttons
        PrimaryButton(
          title: 'Save to History',
          onPressed: controller.saveRecommendations,
          borderColor: CustomColor.primaryLightColor,
          buttonColor: CustomColor.primaryLightColor,
          buttonTextColor: CustomColor.blackColor,
        ),
        SizedBox(height: 12.h),
        PrimaryButton(
          title: 'Start Over',
          onPressed: controller.reset,
          borderColor: CustomColor.primaryLightColor,
          buttonColor: Colors.transparent,
          buttonTextColor: CustomColor.primaryLightColor,
        ),
      ],
    );
  }

  Widget _buildStyleCard(StyleRecommendation rec) {
    final imgUrl =
        'https://api.a0.dev/assets/image?text=${Uri.encodeComponent(rec.imagePrompt.isNotEmpty ? rec.imagePrompt : '${rec.name} hairstyle high fashion professional photography beauty magazine quality salon lighting')}&aspect=1:1';

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: CustomColor.primaryLightColor.withOpacity(0.1),
        ),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: Image.network(
              imgUrl,
              width: 120.w,
              height: 120.h,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 120.w,
                height: 120.h,
                color: Colors.grey[800],
                child: Icon(
                  Icons.face,
                  color: CustomColor.primaryLightColor,
                  size: 40.sp,
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  rec.name,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: CustomColor.whiteColor,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  rec.description,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: CustomColor.cardLightTextColor,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: 8.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: CustomColor.primaryLightColor.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.check_circle,
                        size: 14.sp,
                        color: CustomColor.primaryLightColor,
                      ),
                      SizedBox(width: 4.w),
                      Flexible(
                        child: Text(
                          'Perfect Match',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: CustomColor.primaryLightColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAttributeGrid(
    List<HairAttribute> attributes,
    Rxn<String> selectedValue,
  ) {
    return Wrap(
      spacing: 6.w,
      runSpacing: 6.h,
      children: attributes.map((attr) {
        return Obx(() {
          bool selected = selectedValue.value == attr.id;
          return _selectionCard(
            attr.name,
            attr.icon,
            selected,
            () => selectedValue.value = attr.id,
          );
        });
      }).toList(),
    );
  }

  Widget _selectionCard(
    String title,
    IconData icon,
    bool selected,
    VoidCallback onTap,
  ) {
    double itemWidth =
        (MediaQuery.of(Get.context!).size.width - 16.w - 18.w) / 3.2;
    return InkWell(
      onTap: onTap,
      child: Container(
        width: itemWidth,
        padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 8.w),
        decoration: BoxDecoration(
          color: selected
              ? CustomColor.primaryLightColor
              : const Color(0xFF111111),
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: CustomColor.primaryLightColor.withOpacity(0.12),
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: selected ? Colors.black : CustomColor.primaryLightColor,
              size: 22.sp,
            ),
            SizedBox(height: 4.h),
            Text(
              title,
              style: TextStyle(
                color: selected ? Colors.black : CustomColor.cardLightTextColor,
                fontSize: 10.sp,
                fontWeight: selected ? FontWeight.bold : FontWeight.normal,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryViewContent(BuildContext context) {
    return Obx(() {
      if (controller.history.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.history,
                size: 60.sp,
                color: CustomColor.cardLightTextColor,
              ),
              SizedBox(height: 12.h),
              Text(
                'No Saved Styles',
                style: TextStyle(
                  color: CustomColor.whiteColor,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Your saved style recommendations will appear here',
                style: TextStyle(
                  color: CustomColor.cardLightTextColor,
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
        );
      }

      return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.history.length,
        itemBuilder: (context, index) {
          final item = controller.history[index];
          return _buildHistoryCard(item, index);
        },
      );
    });
  }

  Widget _buildHistoryCard(StyleRecommendationResult item, int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: CustomColor.primaryLightColor.withOpacity(0.12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                item.date != null
                    ? item.date!.substring(0, 10)
                    : 'Unknown Date',
                style: TextStyle(
                  color: CustomColor.whiteColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 15.sp,
                ),
              ),
              InkWell(
                onTap: () => controller.deleteRecommendation(index),
                child: Icon(Icons.delete, color: Colors.red, size: 20.sp),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            'Hair: ${item.length} ${item.texture}',
            style: TextStyle(
              color: CustomColor.cardLightTextColor,
              fontSize: 13.sp,
            ),
          ),
          Text(
            'Face Shape: ${item.faceShape}',
            style: TextStyle(
              color: CustomColor.cardLightTextColor,
              fontSize: 13.sp,
            ),
          ),
          Text(
            '${item.recommendations.length} style recommendations',
            style: TextStyle(
              color: CustomColor.cardLightTextColor,
              fontSize: 13.sp,
            ),
          ),
          SizedBox(height: 12.h),
          PrimaryButton(
            title: 'View Styles',
            onPressed: () {
              controller.selectedLength.value = item.length;
              controller.selectedTexture.value = item.texture;
              controller.selectedShape.value = item.faceShape;
              controller.recommendations.assignAll(item.recommendations);
              controller.viewingHistory.value = false;
            },
            height: 40.h,
            fontSize: 14.sp,
            borderColor: CustomColor.primaryLightColor,
            buttonColor: CustomColor.primaryLightColor,
            buttonTextColor: CustomColor.blackColor,
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(IconData icon, String title) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 14.h),
      child: Row(
        children: [
          Icon(icon, color: CustomColor.primaryLightColor, size: 18.sp),
          SizedBox(width: 8.w),
          Text(
            title,
            style: TextStyle(
              color: CustomColor.whiteColor,
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  void _confirmClearHistory(BuildContext context) {
    Get.defaultDialog(
      title: 'Clear History',
      middleText: 'This cannot be undone.',
      backgroundColor: const Color(0xFF1F1F1F),
      titleStyle: const TextStyle(color: Colors.white),
      middleTextStyle: const TextStyle(color: Colors.white70),
      textConfirm: 'Clear',
      textCancel: 'Cancel',
      confirmTextColor: Colors.white,
      cancelTextColor: CustomColor.primaryLightColor,
      buttonColor: Colors.red,
      onConfirm: controller.clearHistory,
    );
  }
}
