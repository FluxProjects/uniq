import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/others/custom_back_button.dart';
import '../../../../controller/navigation/home/ingredient_checker_controller.dart';

class IngredientCheckerScreen extends StatelessWidget {
  IngredientCheckerScreen({super.key});

  final controller = Get.put(IngredientCheckerController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.blackColor,
      appBar: PrimaryAppBar(
        appBar: AppBar(),
        title: TitleHeading2Widget(
          text: controller.viewingHistory.value
              ? 'Analysis History'
              : 'Ingredient Checker',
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Hero Section
        _buildHeroSection(),

        // Instructions Section
        _buildInstructionsSection(),

        // Input Section
        _buildInputSection(),

        // Results Section
        Obx(() {
          if (controller.analysisResult.value != null) {
            return _buildResultsSection();
          }
          return const SizedBox.shrink();
        }),
      ],
    );
  }

  Widget _buildHeroSection() {
    return Container(
      height: 180.h,
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 20.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        image: const DecorationImage(
          image: NetworkImage(
            'https://api.a0.dev/assets/image?text=beautiful skincare products ingredients laboratory bottles elegant minimal&aspect=16:9',
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          gradient: LinearGradient(
            colors: [
              CustomColor.primaryLightColor.withOpacity(0.7),
              CustomColor.primaryLightColor.withOpacity(0.5),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.science, size: 32.sp, color: CustomColor.whiteColor),
            SizedBox(height: 8.h),
            Text(
              'AI Ingredient Analysis',
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.w700,
                color: CustomColor.whiteColor,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 4.h),
            Text(
              'Discover what\'s in your skincare products',
              style: TextStyle(fontSize: 16.sp, color: CustomColor.whiteColor),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInstructionsSection() {
    return Container(
      margin: EdgeInsets.only(bottom: 20.h),
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: CustomColor.primaryLightColor.withOpacity(0.1),
        ),
      ),
      child: Column(
        children: [
          Text(
            'How to Use',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              color: CustomColor.whiteColor,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16.h),
          _buildInstructionStep(
            '1',
            'Find the Ingredient List',
            'Look for the INCI list on your product packaging or bottle',
          ),
          _buildInstructionStep(
            '2',
            'Copy & Paste',
            'Enter ingredients separated by commas in the box below',
          ),
          _buildInstructionStep(
            '3',
            'Get AI Analysis',
            'Receive detailed safety info and safer alternatives',
          ),
        ],
      ),
    );
  }

  Widget _buildInstructionStep(
    String number,
    String title,
    String description,
  ) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      child: Row(
        children: [
          Container(
            width: 36.w,
            height: 36.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: CustomColor.primaryLightColor,
            ),
            child: Center(
              child: Text(
                number,
                style: TextStyle(
                  color: CustomColor.blackColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: CustomColor.whiteColor,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: CustomColor.cardLightTextColor,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputSection() {
    return Container(
      margin: EdgeInsets.only(bottom: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Enter Ingredients List',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: CustomColor.whiteColor,
            ),
          ),
          SizedBox(height: 12.h),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF111111),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: CustomColor.primaryLightColor.withOpacity(0.2),
              ),
            ),
            child: TextField(
              controller: controller.textController,
              onChanged: (value) => controller.ingredientsText.value = value,
              maxLines: 5,
              style: TextStyle(color: CustomColor.whiteColor, fontSize: 16.sp),
              decoration: InputDecoration(
                hintText:
                    'Example: Water, Glycerin, Niacinamide, Hyaluronic Acid, Fragrance...',
                hintStyle: TextStyle(
                  color: CustomColor.cardLightTextColor,
                  fontSize: 16.sp,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.all(16.r),
              ),
            ),
          ),
          SizedBox(height: 16.h),

          // Example Ingredients
          Text(
            'Try these examples:',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: CustomColor.whiteColor,
            ),
          ),
          SizedBox(height: 12.h),
          ...controller.exampleIngredients.map(
            (example) => _buildExampleChip(example),
          ),

          SizedBox(height: 20.h),

          // Analyze Button
          Obx(() {
            final isAnalyzing = controller.isAnalyzing.value;
            return PrimaryButton(
              title: isAnalyzing ? 'Analyzing...' : 'Analyze Ingredients',
              onPressed: isAnalyzing ? () {} : controller.analyzeIngredients,
              borderColor: CustomColor.primaryLightColor,
              buttonColor: CustomColor.primaryLightColor,
              buttonTextColor: CustomColor.blackColor,
            );
          }),
        ],
      ),
    );
  }

  Widget _buildExampleChip(String example) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      child: InkWell(
        onTap: () => controller.useExampleIngredients(example),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: CustomColor.primaryLightColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: CustomColor.primaryLightColor.withOpacity(0.2),
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.content_copy,
                size: 16.sp,
                color: CustomColor.primaryLightColor,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  example,
                  style: TextStyle(
                    color: CustomColor.primaryLightColor,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResultsSection() {
    final result = controller.analysisResult.value!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Safety Overview
        Container(
          padding: EdgeInsets.all(16.r),
          margin: EdgeInsets.only(bottom: 20.h),
          decoration: BoxDecoration(
            color: CustomColor.primaryLightColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: CustomColor.primaryLightColor.withOpacity(0.2),
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.security,
                size: 24.sp,
                color: CustomColor.primaryLightColor,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  'Safety Analysis Complete',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: CustomColor.primaryLightColor,
                  ),
                ),
              ),
            ],
          ),
        ),

        // Ingredients Analysis
        Text(
          'Ingredient Analysis',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: CustomColor.whiteColor,
          ),
        ),
        SizedBox(height: 16.h),

        ...result.ingredients.map(
          (ingredient) => _buildIngredientCard(ingredient),
        ),

        // Alternatives Section
        if (result.alternatives.isNotEmpty) ...[
          SizedBox(height: 20.h),
          Text(
            'Better Alternatives',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
              color: CustomColor.whiteColor,
            ),
          ),
          SizedBox(height: 16.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: result.alternatives
                .map((alt) => _buildAlternativeChip(alt))
                .toList(),
          ),
        ],

        SizedBox(height: 20.h),

        // Save Button
        PrimaryButton(
          title: 'Save Analysis',
          onPressed: controller.saveAnalysis,
          borderColor: CustomColor.primaryLightColor,
          buttonColor: CustomColor.primaryLightColor,
          buttonTextColor: CustomColor.blackColor,
        ),
        SizedBox(height: 12.h),
        PrimaryButton(
          title: 'Check New Ingredients',
          onPressed: controller.reset,
          borderColor: CustomColor.primaryLightColor,
          buttonColor: Colors.transparent,
          buttonTextColor: CustomColor.primaryLightColor,
        ),
      ],
    );
  }

  Widget _buildIngredientCard(IngredientInfo ingredient) {
    final isSafe = ingredient.safe;
    final cardColor = isSafe
        ? Colors.green.withOpacity(0.1)
        : Colors.red.withOpacity(0.1);
    final borderColor = isSafe
        ? Colors.green.withOpacity(0.3)
        : Colors.red.withOpacity(0.3);
    final iconColor = isSafe ? Colors.green : Colors.red;
    final statusColor = isSafe ? Colors.green : Colors.red;

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: borderColor, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isSafe ? Icons.check_circle : Icons.warning,
                size: 24.sp,
                color: iconColor,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ingredient.name,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: CustomColor.whiteColor,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      ingredient.function,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: CustomColor.cardLightTextColor,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text(
                  isSafe ? 'Safe' : 'Caution',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
          if (!isSafe && ingredient.notes != null) ...[
            SizedBox(height: 8.h),
            Text(
              ingredient.notes!,
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.red,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAlternativeChip(String alternative) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: Colors.green.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.eco, size: 20.sp, color: Colors.green),
          SizedBox(width: 6.w),
          Flexible(
            child: Text(
              alternative,
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.green,
                fontWeight: FontWeight.w500,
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
                'No Saved Analyses',
                style: TextStyle(
                  color: CustomColor.whiteColor,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Your ingredient analyses will appear here',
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

  Widget _buildHistoryCard(IngredientAnalysisResult item, int index) {
    final safeCount = item.ingredients.where((i) => i.safe).length;
    final totalCount = item.ingredients.length;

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
            'Ingredients: $totalCount analyzed',
            style: TextStyle(
              color: CustomColor.cardLightTextColor,
              fontSize: 13.sp,
            ),
          ),
          Text(
            'Safety: $safeCount safe, ${totalCount - safeCount} caution',
            style: TextStyle(
              color: CustomColor.cardLightTextColor,
              fontSize: 13.sp,
            ),
          ),
          if (item.originalText != null) ...[
            SizedBox(height: 4.h),
            Text(
              item.originalText!.length > 50
                  ? '${item.originalText!.substring(0, 50)}...'
                  : item.originalText!,
              style: TextStyle(
                color: CustomColor.cardLightTextColor,
                fontSize: 12.sp,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
          SizedBox(height: 12.h),
          PrimaryButton(
            title: 'View Analysis',
            onPressed: () {
              controller.analysisResult.value = item;
              controller.ingredientsText.value = item.originalText ?? '';
              controller.textController.text = item.originalText ?? '';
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
}
