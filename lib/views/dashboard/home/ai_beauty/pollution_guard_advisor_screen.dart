import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/others/custom_back_button.dart';
import '../../../../controller/navigation/home/pollution_guard_advisor_controller.dart';

class PollutionGuardAdvisorScreen extends StatelessWidget {
  PollutionGuardAdvisorScreen({super.key});

  final controller = Get.put(PollutionGuardAdvisorController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.blackColor,
      appBar: PrimaryAppBar(
        appBar: AppBar(),
        title: TitleHeading2Widget(
          text: controller.viewingHistory.value
              ? 'Advice History'
              : 'Pollution-Guard Advisor',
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
                child: RefreshIndicator(
                  onRefresh: controller.fetchAdvice,
                  color: CustomColor.primaryLightColor,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: Dimensions.paddingSize,
                    ),
                    child: controller.viewingHistory.value
                        ? _buildHistoryViewContent(context)
                        : _buildMainContent(context),
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildMainContent(BuildContext context) {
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
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: CustomColor.primaryLightColor.withOpacity(0.15),
            ),
            image: const DecorationImage(
              image: NetworkImage(
                'https://api.a0.dev/assets/image?text=air pollution protection skincare flatlay dark background&aspect=16:9',
              ),
              fit: BoxFit.cover,
            ),
          ),
        ),

        // Instruction Card
        Container(
          padding: EdgeInsets.all(12.r),
          margin: EdgeInsets.only(bottom: 16.h),
          decoration: BoxDecoration(
            color: CustomColor.primaryLightColor.withOpacity(0.06),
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
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  'We monitor today\'s air quality near you and suggest quick tweaks to shield your skin & hair from pollution.',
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

        // Air Quality Summary
        Obx(() {
          if (controller.airQualityData.value != null) {
            return _buildAirQualitySummary(controller.airQualityData.value!);
          }
          return const SizedBox.shrink();
        }),

        // Loading or Advice Content
        Obx(() {
          if (controller.isLoading.value) {
            return _buildLoadingState();
          } else if (controller.advisorResponse.value != null) {
            return _buildAdviceContent(controller.advisorResponse.value!);
          }
          return const SizedBox.shrink();
        }),

        // Regenerate Button
        SizedBox(height: 32.h),
        Obx(() {
          final isLoading = controller.isLoading.value;
          return PrimaryButton(
            title: isLoading ? 'Thinking...' : 'Regenerate Advice',
            onPressed: isLoading ? () {} : controller.fetchAdvice,
            borderColor: CustomColor.primaryLightColor,
            buttonColor: CustomColor.primaryLightColor,
            buttonTextColor: CustomColor.blackColor,
          );
        }),
      ],
    );
  }

  Widget _buildAirQualitySummary(AirQualityData airQuality) {
    Color aqiColor = _getAQIColor(airQuality.aqiValue);

    return Container(
      padding: EdgeInsets.all(8.r),
      margin: EdgeInsets.only(bottom: 16.h),
      child: Row(
        children: [
          Icon(Icons.cloud, size: 24.sp, color: CustomColor.primaryLightColor),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              'AQI ${airQuality.aqiDesc} (${airQuality.aqiValue}) • PM2.5 ${airQuality.pm25?.toStringAsFixed(1) ?? '–'} µg/m³ • NO₂ ${airQuality.no2?.toStringAsFixed(1) ?? '–'} µg/m³',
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

  Widget _buildLoadingState() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 32.h),
      child: Column(
        children: [
          CircularProgressIndicator(
            color: CustomColor.primaryLightColor,
            strokeWidth: 3,
          ),
          SizedBox(height: 12.h),
          Text(
            'Thinking…',
            style: TextStyle(
              color: CustomColor.cardLightTextColor,
              fontSize: 16.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdviceContent(AdvisorResponse advice) {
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
        _buildAdviceCard(Icons.wb_sunny, advice.morning),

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
        _buildAdviceCard(Icons.nightlight_round, advice.evening),

        // Optional Product
        if (advice.optionalProduct != null) ...[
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
          _buildAdviceCard(
            Icons.spa,
            '${advice.optionalProduct!.type}: ${advice.optionalProduct!.why}',
          ),
        ],

        SizedBox(height: 20.h),

        // Save Button
        PrimaryButton(
          title: 'Save Advice',
          onPressed: controller.saveAdvice,
          borderColor: CustomColor.primaryLightColor,
          buttonColor: Colors.transparent,
          buttonTextColor: CustomColor.primaryLightColor,
        ),
      ],
    );
  }

  Widget _buildAdviceCard(IconData icon, String text) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: CustomColor.primaryLightColor.withOpacity(0.1),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 24.sp, color: CustomColor.primaryLightColor),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: CustomColor.whiteColor,
                fontSize: 14.sp,
                height: 1.4,
              ),
            ),
          ),
        ],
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
                'No Saved Advice',
                style: TextStyle(
                  color: CustomColor.whiteColor,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Your pollution protection advice will appear here',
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

  Widget _buildHistoryCard(PollutionAdviceResult item, int index) {
    Color aqiColor = _getAQIColor(item.airQuality.aqiValue);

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
                onTap: () => controller.deleteAdvice(index),
                child: Icon(Icons.delete, color: Colors.red, size: 20.sp),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: aqiColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  'AQI ${item.airQuality.aqiValue}',
                  style: TextStyle(
                    color: aqiColor,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  item.airQuality.aqiDesc,
                  style: TextStyle(
                    color: CustomColor.cardLightTextColor,
                    fontSize: 13.sp,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Text(
            'PM2.5: ${item.airQuality.pm25?.toStringAsFixed(1) ?? '–'} µg/m³',
            style: TextStyle(
              color: CustomColor.cardLightTextColor,
              fontSize: 13.sp,
            ),
          ),
          SizedBox(height: 12.h),
          PrimaryButton(
            title: 'View Advice',
            onPressed: () {
              controller.airQualityData.value = item.airQuality;
              controller.advisorResponse.value = item.advice;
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

  Color _getAQIColor(int aqi) {
    if (aqi <= 50) return Colors.green;
    if (aqi <= 100) return Colors.yellow;
    if (aqi <= 150) return Colors.orange;
    if (aqi <= 200) return Colors.red;
    if (aqi <= 300) return Colors.purple;
    return Colors.brown;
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
