import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/others/custom_back_button.dart';
import '../../../../controller/navigation/home/skin_analyzer_controller.dart';

class SkinAnalyzerScreen extends StatelessWidget {
  SkinAnalyzerScreen({super.key});

  final controller = Get.put(SkinAnalyzerController());

  final Map<String, Map<String, String>> concernPositions = {
    'Acne': {'top': '35%', 'left': '50%'},
    'Wrinkles': {'top': '30%', 'left': '35%'},
    'Pigmentation': {'top': '50%', 'left': '80%'},
    'Hydration': {'top': '75%', 'left': '50%'},
    'Texture': {'top': '50%', 'left': '20%'},
    'Sun Damage': {'top': '30%', 'left': '65%'},
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.blackColor,
      appBar: PrimaryAppBar(
        appBar: AppBar(),
        title: TitleHeading2Widget(
          text: controller.viewingHistory.value
              ? 'Analysis History'
              : 'Skin Analysis',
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
                      : _buildAnalysisSection(context),
                ),
              ),
              if (!controller.viewingHistory.value) _buildFooterButton(),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildAnalysisSection(BuildContext context) {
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
                'https://api.a0.dev/assets/image?text=professional skin analysis, dermatology, clean lighting, medical aesthetic&aspect=16:9',
              ),
              fit: BoxFit.cover,
            ),
          ),
        ),

        Text(
          'AI Skin Analysis',
          style: TextStyle(
            color: CustomColor.whiteColor,
            fontSize: 22.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          'Get a detailed analysis of your skin condition using advanced AI technology.',
          style: TextStyle(
            color: CustomColor.cardLightTextColor,
            fontSize: 14.sp,
          ),
        ),
        SizedBox(height: 20.h),

        // Upload Section
        _buildUploadSection(),

        // Analysis Results
        Obx(() {
          if (controller.analysisResult.value != null) {
            return _buildAnalysisResults();
          }
          return const SizedBox.shrink();
        }),

        // Features Section
        SizedBox(height: 32.h),
        _buildFeaturesSection(),
      ],
    );
  }

  Widget _buildUploadSection() {
    return Column(
      children: [
        Obx(() {
          if (controller.selectedImage.value != null) {
            return _buildImageWithOverlay();
          } else {
            return _buildUploadPlaceholder();
          }
        }),
        SizedBox(height: 16.h),
        Row(
          children: [
            Expanded(
              child: PrimaryButton(
                title: 'Choose Photo',
                onPressed: controller.pickImageFromGallery,
                borderColor: CustomColor.primaryLightColor,
                buttonColor: CustomColor.primaryLightColor,
                buttonTextColor: CustomColor.blackColor,
                height: 48.h,
              ),
            ),
          ],
        ),
        SizedBox(height: 32.h),
      ],
    );
  }

  Widget _buildImageWithOverlay() {
    return Container(
      width: double.infinity,
      height: 240.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: CustomColor.primaryLightColor.withOpacity(0.15),
        ),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: Image.file(
              controller.selectedImage.value!,
              width: double.infinity,
              height: 240.h,
              fit: BoxFit.cover,
            ),
          ),
          // Overlay dots for concerns
          Obx(() {
            if (controller.analysisResult.value != null) {
              return Stack(
                children: controller.analysisResult.value!.concerns.map((
                  concern,
                ) {
                  final pos = concernPositions[concern.type];
                  if (pos == null) return const SizedBox.shrink();

                  return Positioned(
                    top: _parsePercentage(pos['top']!, 240.h),
                    left: _parsePercentage(
                      pos['left']!,
                      MediaQuery.of(Get.context!).size.width - 16.w,
                    ),
                    child: Container(
                      width: 20.w,
                      height: 20.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: CustomColor.primaryLightColor,
                          width: 2,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              );
            }
            return const SizedBox.shrink();
          }),
        ],
      ),
    );
  }

  Widget _buildUploadPlaceholder() {
    return Container(
      width: double.infinity,
      height: 240.h,
      decoration: BoxDecoration(
        color: CustomColor.primaryLightColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: CustomColor.primaryLightColor.withOpacity(0.1),
          style: BorderStyle.solid,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.add_a_photo,
            size: 40.sp,
            color: CustomColor.primaryLightColor,
          ),
          SizedBox(height: 16.h),
          Text(
            'Upload a clear selfie',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: CustomColor.primaryLightColor,
            ),
          ),
          SizedBox(height: 8.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Text(
              'Ensure good lighting and neutral expression',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.sp,
                color: CustomColor.cardLightTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalysisResults() {
    final result = controller.analysisResult.value!;

    return Container(
      margin: EdgeInsets.symmetric(vertical: 24.h),
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: CustomColor.primaryLightColor.withOpacity(0.1),
        ),
      ),
      child: Column(
        children: [
          // Overall Score
          Column(
            children: [
              Text(
                'Overall Skin Health',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: CustomColor.whiteColor,
                ),
              ),
              SizedBox(height: 12.h),
              Container(
                width: 120.w,
                height: 120.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: CustomColor.primaryLightColor,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${result.overallHealth}',
                      style: TextStyle(
                        fontSize: 36.sp,
                        fontWeight: FontWeight.w700,
                        color: CustomColor.blackColor,
                      ),
                    ),
                    Text(
                      '/ 100',
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: CustomColor.blackColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 24.h),

          // Detailed Analysis
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Detailed Analysis',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: CustomColor.whiteColor,
              ),
            ),
          ),
          SizedBox(height: 16.h),

          ...result.concerns.map((concern) => _buildConcernItem(concern)),

          SizedBox(height: 24.h),

          // Recommendations
          Container(
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              color: CustomColor.primaryLightColor.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Recommendations',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: CustomColor.whiteColor,
                  ),
                ),
                SizedBox(height: 16.h),
                ...result.recommendations.map(
                  (recommendation) => _buildRecommendationItem(recommendation),
                ),
              ],
            ),
          ),

          SizedBox(height: 20.h),

          // Save Button
          PrimaryButton(
            title: 'Save Analysis',
            onPressed: controller.saveAnalysis,
            borderColor: CustomColor.primaryLightColor,
            buttonColor: CustomColor.primaryLightColor,
            buttonTextColor: CustomColor.blackColor,
          ),
        ],
      ),
    );
  }

  Widget _buildConcernItem(SkinConcern concern) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  concern.type,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: CustomColor.whiteColor,
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              Flexible(
                child: Text(
                  concern.level,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: CustomColor.primaryLightColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Container(
            height: 8.h,
            decoration: BoxDecoration(
              color: CustomColor.primaryLightColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(4.r),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: concern.score / 100,
              child: Container(
                decoration: BoxDecoration(
                  color: CustomColor.primaryLightColor,
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendationItem(String recommendation) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle,
            size: 20.sp,
            color: CustomColor.primaryLightColor,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              recommendation,
              style: TextStyle(
                fontSize: 16.sp,
                color: CustomColor.cardLightTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'What We Analyze',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: CustomColor.whiteColor,
          ),
        ),
        SizedBox(height: 16.h),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16.w,
            mainAxisSpacing: 16.h,
            childAspectRatio: 1.8,
          ),
          itemCount: controller.skinConcerns.length,
          itemBuilder: (context, index) {
            final concern = controller.skinConcerns[index];
            return _buildFeatureCard(concern);
          },
        ),
      ],
    );
  }

  Widget _buildFeatureCard(SkinConcernInfo concern) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: CustomColor.primaryLightColor.withOpacity(0.1),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 36.w,
            height: 36.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: CustomColor.primaryLightColor.withOpacity(0.1),
            ),
            child: Icon(
              concern.icon,
              size: 20.sp,
              color: CustomColor.primaryLightColor,
            ),
          ),
          SizedBox(height: 8.h),
          Flexible(
            child: Text(
              concern.title,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                color: CustomColor.whiteColor,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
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
                'No Saved Analyses',
                style: TextStyle(
                  color: CustomColor.whiteColor,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Your saved analyses will appear here',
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

  Widget _buildHistoryCard(SkinAnalysisResult item, int index) {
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
                onTap: () => controller.deleteAnalysis(index),
                child: Icon(Icons.delete, color: Colors.red, size: 20.sp),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            'Overall Health: ${item.overallHealth}/100',
            style: TextStyle(
              color: CustomColor.cardLightTextColor,
              fontSize: 13.sp,
            ),
          ),
          Text(
            'Concerns: ${item.concerns.map((c) => c.type).join(', ')}',
            style: TextStyle(
              color: CustomColor.cardLightTextColor,
              fontSize: 13.sp,
            ),
          ),
          SizedBox(height: 12.h),
          PrimaryButton(
            title: 'View Details',
            onPressed: () {
              controller.analysisResult.value = item;
              // Navigate back to main view to show results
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

  Widget _buildFooterButton() {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: CustomColor.blackColor,
        border: Border(
          top: BorderSide(
            color: CustomColor.primaryLightColor.withOpacity(0.2),
            width: 1,
          ),
        ),
      ),
      child: Obx(() {
        final isAnalyzing = controller.isAnalyzing.value;
        final hasImage = controller.selectedImage.value != null;
        return PrimaryButton(
          title: isAnalyzing ? 'Analyzing...' : 'Analyze Skin',
          onPressed: (!hasImage || isAnalyzing)
              ? () {}
              : () => controller.analyzeImage(),
          borderColor: (!hasImage || isAnalyzing)
              ? Colors.grey
              : CustomColor.primaryLightColor,
          buttonColor: (!hasImage || isAnalyzing)
              ? Colors.grey
              : CustomColor.primaryLightColor,
          buttonTextColor: (!hasImage || isAnalyzing)
              ? CustomColor.cardLightTextColor
              : CustomColor.blackColor,
        );
      }),
    );
  }

  double _parsePercentage(String percentage, double total) {
    final value = double.parse(percentage.replaceAll('%', ''));
    return (value / 100) * total;
  }
}
