import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/others/custom_back_button.dart';
import '../../../../controller/ai_beauty/skincare_controller.dart';
import '../../../../backend/model/ai_beauty/skincare_models.dart';
import 'skincare_routine_results_screen.dart';

class SkincareRoutineScreen extends StatelessWidget {
  SkincareRoutineScreen({super.key});

  final controller = Get.put(SkincareController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.blackColor,
      appBar: PrimaryAppBar(
        appBar: AppBar(),
        title: TitleHeading2Widget(
          text: controller.viewingHistory.value
              ? 'Routine History'
              : 'Skincare Routine',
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
                      : _buildInputSection(context),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildInputSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Hero Image Placeholder (Using standard container if network image fails or just a placeholder color/icon)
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
            image: DecorationImage(
              image: NetworkImage(
                'https://api.a0.dev/assets/image?text=luxury black and gold skincare flat lay, serums, creams, soft light, high-end editorial&aspect=16:9',
              ),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Text(
          'Personalized Routine',
          style: TextStyle(
            color: CustomColor.whiteColor,
            fontSize: 22.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          'Choose your skin type and concerns (up to 3) to generate a custom plan.',
          style: TextStyle(
            color: CustomColor.cardLightTextColor,
            fontSize: 14.sp,
          ),
        ),
        SizedBox(height: 20.h),

        _sectionTitle(Icons.face, 'Skin Type'),
        Wrap(
          spacing: 6.w,
          runSpacing: 6.h,
          children: controller.skinTypes.map((type) {
            return Obx(() {
              bool selected = controller.selectedSkinType.value == type.id;
              return _selectionCard(
                type.name,
                type.iconData!,
                selected,
                () => controller.selectedSkinType.value = type.id,
              );
            });
          }).toList(),
        ),

        _sectionTitle(Icons.priority_high, 'Concerns'),
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: controller.skinConcerns.map((concern) {
            return Obx(() {
              bool selected = controller.selectedConcerns.contains(concern.id);
              return _tagChip(
                concern.name,
                concern.iconData!,
                selected,
                () => controller.toggleConcern(concern.id),
              );
            });
          }).toList(),
        ),

        SizedBox(height: 30.h),
        Obx(() {
          final isGenerating = controller.isGenerating.value;
          return PrimaryButton(
            title: isGenerating ? 'Generating...' : 'Generate My Routine',
            onPressed: isGenerating ? () {} : controller.generateRoutine,
            borderColor: CustomColor.primaryLightColor,
            buttonColor: CustomColor.primaryLightColor,
            buttonTextColor: CustomColor.blackColor,
          );
        }),
      ],
    );
  }

  Widget _buildHistoryViewContent(BuildContext context) {
    return Column(
      children: [
        Obx(() {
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
                    'No Saved Routines',
                    style: TextStyle(
                      color: CustomColor.whiteColor,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Your saved routines will appear here',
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
              return _historyCard(item, index);
            },
          );
        }),
      ],
    );
  }

  void _confirmClearHistory(BuildContext context) {
    Get.defaultDialog(
      title: 'Clear History',
      middleText: 'This cannot be undone.',
      backgroundColor: const Color(0xFF1F1F1F),
      titleStyle: TextStyle(color: Colors.white),
      middleTextStyle: TextStyle(color: Colors.white70),
      textConfirm: 'Clear',
      textCancel: 'Cancel',
      confirmTextColor: Colors.white,
      cancelTextColor: CustomColor.primaryLightColor,
      buttonColor: Colors.red,
      onConfirm: controller.clearHistory,
    );
  }

  Widget _historyCard(Routine item, int index) {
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
                onTap: () => controller.deleteRoutine(index),
                child: Icon(Icons.delete, color: Colors.red, size: 20.sp),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            'Skin Type: ${item.skinType.name}',
            style: TextStyle(
              color: CustomColor.cardLightTextColor,
              fontSize: 13.sp,
            ),
          ),
          Text(
            'Concerns: ${item.concerns.map((c) => c.name).join(', ')}',
            style: TextStyle(
              color: CustomColor.cardLightTextColor,
              fontSize: 13.sp,
            ),
          ),
          SizedBox(height: 12.h),
          PrimaryButton(
            title: 'View',
            onPressed: () {
              controller.routine.value = item;
              Get.to(() => SkincareRoutineResultsScreen());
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

  Widget _selectionCard(
    String title,
    IconData icon,
    bool selected,
    VoidCallback onTap,
  ) {
    double itemWidth =
        (MediaQuery.of(Get.context!).size.width - 16.w - 18.w) / 4.1;
    return InkWell(
      onTap: onTap,
      child: Container(
        width: itemWidth,
        padding: EdgeInsets.symmetric(vertical: 14.h),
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
            ),
          ],
        ),
      ),
    );
  }

  Widget _tagChip(
    String title,
    IconData icon,
    bool selected,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: selected
              ? CustomColor.primaryLightColor
              : const Color(0xFF151515),
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(
            color: CustomColor.primaryLightColor.withOpacity(0.12),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: selected ? Colors.black : CustomColor.cardLightTextColor,
              size: 18.sp,
            ),
            SizedBox(width: 6.w),
            Flexible(
              child: Text(
                title,
                style: TextStyle(
                  color: selected ? Colors.black : CustomColor.cardLightTextColor,
                  fontSize: 13.sp,
                ),
              ),
            ),
          ],
        ),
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

  // Removed _primaryButton and _outlineButton as we are using standard PrimaryButton now
}
