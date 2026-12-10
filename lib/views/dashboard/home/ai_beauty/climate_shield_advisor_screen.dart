import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/others/custom_back_button.dart';
import '../../../../controller/navigation/home/climate_shield_advisor_controller.dart';

class ClimateShieldAdvisorScreen extends StatelessWidget {
  ClimateShieldAdvisorScreen({super.key});

  final controller = Get.put(
    ClimateShieldAdvisorController(),
    permanent: false,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.blackColor,
      appBar: PrimaryAppBar(
        appBar: AppBar(),
        title: TitleHeading2Widget(
          text: 'Climate-Shield Advisor',
          fontWeight: FontWeight.bold,
          color: CustomColor.primaryLightColor,
          maxLines: 1,
          textOverflow: TextOverflow.ellipsis,
        ),
        backgroundColor: CustomColor.transparentColor,
        elevation: 0,
        autoLeading: false,
        leading: CustomBackButton(onTap: () => Get.back()),
        appbarColor: CustomColor.transparentColor,
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: controller.refreshAdvice,
          color: CustomColor.primaryLightColor,
          backgroundColor: CustomColor.blackColor,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.all(16.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hero Image
                Container(
                  height: 180.h,
                  width: double.infinity,
                  margin: EdgeInsets.only(bottom: 20.h),
                  decoration: BoxDecoration(
                    color: Colors.grey[900],
                    borderRadius: BorderRadius.circular(16.r),
                    image: const DecorationImage(
                      image: NetworkImage(
                        'https://api.a0.dev/assets/image?text=beauty%20skincare%20routine%20weather%20luxury%20flatlay&aspect=16:9',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                // Instruction Card
                Container(
                  padding: EdgeInsets.all(12.r),
                  decoration: BoxDecoration(
                    color: CustomColor.primaryLightColor.withOpacity(0.06),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.lightbulb,
                        size: 24.sp,
                        color: CustomColor.primaryLightColor,
                      ),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Text(
                          'We combine today\'s weather with your profile to suggest small tweaks that protect your skin from heat, UV, wind and more.',
                          style: TextStyle(
                            color: CustomColor.whiteColor,
                            fontSize: 14.sp,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 16.h),

                // Weather Summary
                Obx(() {
                  if (controller.weather.value != null) {
                    final weather = controller.weather.value!;
                    return Container(
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                      child: Row(
                        children: [
                          Icon(
                            Icons.wb_cloudy,
                            size: 24.sp,
                            color: CustomColor.primaryLightColor,
                          ),
                          SizedBox(width: 8.w),
                          Expanded(
                            child: Text(
                              '${DateTime.now().toString().substring(0, 10)} • ${weather.temperature.toStringAsFixed(0)}°C • Humidity ${weather.humidity ?? '–'}% • UV ${weather.uvIndex ?? '–'}',
                              style: TextStyle(
                                color: CustomColor.cardLightTextColor,
                                fontSize: 14.sp,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                }),

                // Loading or Advice Content
                Obx(() {
                  if (controller.isLoading.value) {
                    return Container(
                      margin: EdgeInsets.only(top: 32.h),
                      child: Column(
                        children: [
                          CircularProgressIndicator(
                            color: CustomColor.primaryLightColor,
                          ),
                          SizedBox(height: 12.h),
                          Text(
                            'Thinking…',
                            style: TextStyle(
                              color: CustomColor.cardLightTextColor,
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  if (controller.advisor.value != null) {
                    return _buildAdviceContent();
                  }

                  return const SizedBox.shrink();
                }),

                SizedBox(height: 32.h),

                // Regenerate Button
                Obx(() {
                  return PrimaryButton(
                    title: controller.isLoading.value
                        ? 'Loading...'
                        : 'Regenerate Advice',
                    onPressed: controller.isLoading.value
                        ? () {}
                        : () => controller.fetchAdvice(),
                    borderColor: controller.isLoading.value
                        ? Colors.grey
                        : CustomColor.primaryLightColor,
                    buttonColor: controller.isLoading.value
                        ? Colors.grey
                        : CustomColor.primaryLightColor,
                    buttonTextColor: controller.isLoading.value
                        ? CustomColor.cardLightTextColor
                        : CustomColor.blackColor,
                    height: 48.h,
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAdviceContent() {
    final advisor = controller.advisor.value!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 24.h),

        // Morning Tweak
        Text(
          'Morning Tweak',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: CustomColor.whiteColor,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          padding: EdgeInsets.all(12.r),
          decoration: BoxDecoration(
            color: CustomColor.whiteColor,
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.wb_sunny,
                size: 24.sp,
                color: CustomColor.primaryLightColor,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  advisor.morning,
                  style: TextStyle(
                    color: CustomColor.blackColor,
                    fontSize: 14.sp,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 16.h),

        // Evening Tweak
        Text(
          'Evening Tweak',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: CustomColor.whiteColor,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          padding: EdgeInsets.all(12.r),
          decoration: BoxDecoration(
            color: CustomColor.whiteColor,
            borderRadius: BorderRadius.circular(12.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.nightlight_round,
                size: 24.sp,
                color: CustomColor.primaryLightColor,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  advisor.evening,
                  style: TextStyle(
                    color: CustomColor.blackColor,
                    fontSize: 14.sp,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),

        // Optional Product
        if (advisor.optionalProduct != null) ...[
          SizedBox(height: 16.h),
          Text(
            'Optional Product',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: CustomColor.whiteColor,
            ),
          ),
          SizedBox(height: 8.h),
          Container(
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              color: CustomColor.whiteColor,
              borderRadius: BorderRadius.circular(12.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.spa,
                  size: 24.sp,
                  color: CustomColor.primaryLightColor,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    '${advisor.optionalProduct!.type}: ${advisor.optionalProduct!.why}',
                    style: TextStyle(
                      color: CustomColor.blackColor,
                      fontSize: 14.sp,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
