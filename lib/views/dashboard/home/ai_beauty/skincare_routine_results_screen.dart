import '../../../../utils/basic_screen_imports.dart';
import '../../../../controller/ai_beauty/skincare_controller.dart';
import '../../../../backend/model/ai_beauty/skincare_models.dart';

class SkincareRoutineResultsScreen extends StatelessWidget {
  SkincareRoutineResultsScreen({super.key});

  final controller = Get.find<SkincareController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.blackColor,
      appBar: PrimaryAppBar(
        appBar: AppBar(),
        title: TitleHeading2Widget(
          text: 'Your Routine',
          fontWeight: FontWeight.bold,
          color: CustomColor.primaryLightColor,
          maxLines: 1,
          textOverflow: TextOverflow.ellipsis,
        ),
        backgroundColor: CustomColor.transparentColor,
        elevation: 0,
        autoLeading: true,
        appbarColor: CustomColor.transparentColor,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: 8.w,
                  vertical: Dimensions.paddingSize,
                ),
                child: _buildResultSection(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultSection(BuildContext context) {
    // If routine is null, we shouldn't be here, but handle gracefully
    if (controller.routine.value == null) return Container();

    final r = controller.routine.value!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(14.r),
          margin: EdgeInsets.only(bottom: 16.h),
          decoration: BoxDecoration(
            color: CustomColor.primaryLightColor.withOpacity(0.06),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: CustomColor.primaryLightColor.withOpacity(0.12),
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.check_circle,
                color: CustomColor.primaryLightColor,
                size: 28.sp,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your Personalized Routine',
                      style: TextStyle(
                        color: CustomColor.whiteColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'For ${r.skinType.name} skin with ${r.concerns.map((c) => c.name).join(', ')}',
                      style: TextStyle(
                        color: CustomColor.cardLightTextColor,
                        fontSize: 13.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        _sectionTitle(Icons.wb_sunny, 'Morning Routine'),
        ...r.morningRoutine.map((step) => _stepCard(step)),

        _sectionTitle(Icons.nightlight_round, 'Evening Routine'),
        ...r.eveningRoutine.map((step) => _stepCard(step)),

        _sectionTitle(Icons.event, 'Weekly Treatments'),
        ...r.weeklyTreatments.map((step) => _stepCard(step)),

        SizedBox(height: 20.h),
        Obx(
          () => _primaryButton(
            'Save Routine',
            controller.isSaving.value ? null : controller.saveRoutine,
            isLoading: controller.isSaving.value,
          ),
        ),
        SizedBox(height: 12.h),
        _outlineButton('Create New Routine', () {
          // Reset and go back
          controller.routine.value = null;
          controller.selectedSkinType.value = null;
          controller.selectedConcerns.clear();
          Get.back(); // Go back to input screen
        }),
        SizedBox(height: 30.h),
      ],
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

  Widget _stepCard(RoutineStep step) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.r),
      margin: EdgeInsets.only(bottom: 12.h),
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
          Text(
            '${step.step != null ? "${step.step}. " : ""}${step.name}${step.frequency != null ? " (${step.frequency})" : ""}',
            style: TextStyle(
              color: CustomColor.whiteColor,
              fontSize: 15.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            step.description,
            style: TextStyle(
              color: CustomColor.cardLightTextColor,
              fontSize: 13.sp,
              height: 1.5,
            ),
          ),
          SizedBox(height: 10.h),
          _subHeader('Key Ingredients', Icons.science),
          Text(
            step.ingredients.join(', '),
            style: TextStyle(
              color: CustomColor.cardLightTextColor,
              fontSize: 13.sp,
            ),
          ),
          SizedBox(height: 6.h),
          _subHeader('Benefit', Icons.star),
          Text(
            step.benefit,
            style: TextStyle(
              color: CustomColor.cardLightTextColor,
              fontSize: 13.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _subHeader(String title, IconData icon) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: Row(
        children: [
          Icon(icon, color: CustomColor.primaryLightColor, size: 14.sp),
          SizedBox(width: 4.w),
          Text(
            title,
            style: TextStyle(
              color: CustomColor.whiteColor,
              fontSize: 13.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _primaryButton(
    String text,
    VoidCallback? onTap, {
    bool isLoading = false,
    double? height,
    double? fontSize,
  }) {
    return InkWell(
      onTap: isLoading ? null : onTap,
      child: Container(
        height: height ?? 56.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: onTap != null
              ? CustomColor.primaryLightColor
              : CustomColor.primaryLightColor.withOpacity(0.5),
          borderRadius: BorderRadius.circular(28.r),
        ),
        child: isLoading
            ? SizedBox(
                height: 24.h,
                width: 24.h,
                child: CircularProgressIndicator(
                  color: Colors.black,
                  strokeWidth: 2,
                ),
              )
            : Text(
                text,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: fontSize ?? 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }

  Widget _outlineButton(String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 56.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(28.r),
          border: Border.all(color: CustomColor.primaryLightColor),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: CustomColor.primaryLightColor,
            fontSize: 16.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
