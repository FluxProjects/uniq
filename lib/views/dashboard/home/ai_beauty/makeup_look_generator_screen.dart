import '../../../../controller/navigation/home/makeup_look_generator_controller.dart';
import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/others/custom_back_button.dart';

class MakeupLookGeneratorScreen extends GetView<MakeupLookGeneratorController> {
  const MakeupLookGeneratorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize controller if not already done by routing
    if (!Get.isRegistered<MakeupLookGeneratorController>()) {
      Get.put(MakeupLookGeneratorController());
    }

    return Scaffold(
      backgroundColor: CustomColor.blackColor,
      appBar: PrimaryAppBar(
        appBar: AppBar(),
        title: TitleHeading2Widget(
          text: controller.viewingHistory.value ? 'Makeup History' : 'Makeup Look Generator',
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
                      icon: Icon(Icons.delete_sweep, color: CustomColor.primaryLightColor),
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
      body: Obx(() {
        if (controller.viewingHistory.value) {
          return _buildHistoryViewContent(context);
        } else if (controller.result.value == null) {
          return _selectionView(context);
        } else {
          return _resultView(context);
        }
      }),
    );
  }

  Widget _selectionView(BuildContext context) {
    return ListView(
      padding: EdgeInsets.only(
        left: 8.w,
        right: 8.w,
        bottom: Dimensions.paddingSize,
      ),
      children: [
        verticalSpace(Dimensions.heightSize),
        // Hero Image
        ClipRRect(
          borderRadius: BorderRadius.circular(Dimensions.radius * 1.6),
          child: Image.network(
            'https://api.a0.dev/assets/image?text=glamorous%20makeup%20products%20with%20gold%20accents%20on%20black%20marble%20background%20with%20soft%20lighting&aspect=16:9',
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              height: 200,
              color: Colors.grey[900],
              child: const Icon(Icons.image, color: Colors.white24, size: 50),
            ),
          ),
        ),
        verticalSpace(Dimensions.heightSize * 2),

        TitleHeading1Widget(
          text: 'Create Your Signature Makeup',
          color: CustomColor.whiteColor,
          fontWeight: FontWeight.bold,
        ),
        verticalSpace(Dimensions.heightSize * 0.5),
        TitleHeading4Widget(
          text: 'Select your preferences and let our AI craft the perfect look',
          color: CustomColor.whiteColor.withOpacity(0.6),
        ),
        verticalSpace(Dimensions.heightSize * 2),

        _sectionTitle('Look / Style'),
        _buildGrid(controller.looks, controller.selectedLook),

        _sectionTitle('Skin Tone'),
        _buildGrid(controller.skinTones, controller.selectedTone),

        _sectionTitle('Undertone'),
        _buildGrid(controller.undertones, controller.selectedUndertone),

        _sectionTitle('Occasion'),
        _buildGrid(controller.occasions, controller.selectedOccasion),

        verticalSpace(Dimensions.heightSize * 3),

        Obx(() {
          final isLoading = controller.isLoading.value;
          return PrimaryButton(
            title: isLoading
                ? 'Generating...'
                : (controller.getSelectionCount() == 4
                      ? 'Generate Your Look'
                      : 'Complete All Selections'),
            onPressed: isLoading ? () {} : controller.handleGenerate,
            borderColor: CustomColor.primaryLightColor,
            buttonColor: CustomColor.primaryLightColor,
            buttonTextColor: CustomColor.blackColor,
          );
        }),
        verticalSpace(Dimensions.heightSize * 2),
      ],
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: Dimensions.heightSize),
      child: TitleHeading3Widget(
        text: title,
        color: CustomColor.whiteColor,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildGrid(List<Map<String, dynamic>> items, RxString selectedId) {
    return Wrap(
      spacing: 6.w,
      runSpacing: 4.h,
      children: items.map((item) {
        final isSelected = selectedId.value == item['id'];
        return GestureDetector(
          onTap: () => selectedId.value = item['id'],
          child: Container(
            width: (Get.width - 16.w - 18.w) / 4.1,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
            decoration: BoxDecoration(
              color: isSelected
                  ? CustomColor.primaryLightColor
                  : Colors.grey[900],
              borderRadius: BorderRadius.circular(Dimensions.radius * 1.5),
              border: Border.all(
                color: isSelected
                    ? CustomColor.primaryLightColor
                    : Colors.white10,
              ),
            ),
            child: Column(
              children: [
                Icon(
                  item['icon'],
                  color: isSelected
                      ? CustomColor.blackColor
                      : CustomColor.primaryLightColor,
                  size: 22.sp,
                ),
                verticalSpace(4.h),
                Text(
                  item['name'],
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: isSelected ? CustomColor.blackColor : Colors.white70,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _resultView(BuildContext context) {
    final result = controller.result.value!;
    return ListView(
      padding: EdgeInsets.symmetric(
        horizontal: 8.w,
        vertical: Dimensions.paddingSize,
      ),
      children: [
        TitleHeading1Widget(
          text: 'Your AI Makeup Look',
          color: CustomColor.whiteColor,
          fontWeight: FontWeight.bold,
        ),
        verticalSpace(4),
        TitleHeading4Widget(
          text:
              'Perfect ${controller.selectedLook.value} look for ${controller.selectedOccasion.value} occasions',
          color: CustomColor.whiteColor.withOpacity(0.6),
        ),
        verticalSpace(Dimensions.heightSize * 2),

        // Result Image
        ClipRRect(
          borderRadius: BorderRadius.circular(Dimensions.radius * 2),
          child: Image.network(
            'https://api.a0.dev/assets/image?text=${Uri.encodeComponent(result.imagePrompt)}&aspect=1:1&seed=42',
            height: 350,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              height: 350,
              color: Colors.grey[900],
              child: const Icon(Icons.face, color: Colors.white24, size: 80),
            ),
          ),
        ),
        verticalSpace(Dimensions.heightSize * 2),

        // Color Palette
        _resultCard(
          title: 'Color Palette',
          child: Wrap(
            alignment: WrapAlignment.spaceAround,
            spacing: 16,
            runSpacing: 16,
            children: result.colorPalette.map((c) => _colorSwatch(c)).toList(),
          ),
        ),

        // Application Steps
        _resultCard(
          title: 'Application Steps',
          child: Column(
            children: result.stepByStep.asMap().entries.map((entry) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 26,
                      height: 26,
                      decoration: BoxDecoration(
                        color: CustomColor.primaryLightColor,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '${entry.key + 1}',
                          style: const TextStyle(
                            color: CustomColor.blackColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                    horizontalSpace(12),
                    Expanded(
                      child: Text(
                        entry.value,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),

        // Product Recommendations
        _resultCard(
          title: 'Product Recommendations',
          child: Column(
            children: result.productRecommendations
                .map((p) => _productItem(p))
                .toList(),
          ),
        ),

        verticalSpace(Dimensions.heightSize),

        PrimaryButton(
          title: 'Save to Beauty Diary',
          onPressed: controller.saveLook,
          buttonColor: CustomColor.primaryLightColor,
          borderColor: CustomColor.primaryLightColor,
          buttonTextColor: CustomColor.blackColor,
        ),
        verticalSpace(12),
        PrimaryButton(
          title: 'Create Another Look',
          onPressed: controller.reset,
          buttonColor: Colors.transparent,
          borderColor: CustomColor.primaryLightColor,
          buttonTextColor: CustomColor.primaryLightColor,
        ),
        verticalSpace(Dimensions.heightSize * 2),
      ],
    );
  }

  Widget _resultCard({required String title, required Widget child}) {
    return Container(
      margin: EdgeInsets.only(bottom: Dimensions.heightSize * 2),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(Dimensions.radius * 2),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitleHeading3Widget(
            text: title,
            color: CustomColor.whiteColor,
            fontWeight: FontWeight.bold,
          ),
          verticalSpace(16),
          child,
        ],
      ),
    );
  }

  Widget _colorSwatch(dynamic c) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: c.color,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
        ),
        verticalSpace(6),
        SizedBox(
          width: 60,
          child: Text(
            c.name,
            style: const TextStyle(fontSize: 10, color: Colors.white70),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  Widget _productItem(dynamic p) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.grey[800],
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.shopping_bag,
              color: CustomColor.primaryLightColor,
              size: 20,
            ),
          ),
          horizontalSpace(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  p.brand,
                  style: TextStyle(
                    color: CustomColor.primaryLightColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                Text(
                  p.product,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                ),
                Text(
                  'Shade: ${p.shade}',
                  style: const TextStyle(color: Colors.white60, fontSize: 12),
                ),
              ],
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
              Icon(Icons.history, size: 60.sp, color: CustomColor.cardLightTextColor),
              SizedBox(height: 12.h),
              Text(
                'No Saved Looks',
                style: TextStyle(
                  color: CustomColor.whiteColor,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Your saved makeup looks will appear here',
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
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: Dimensions.paddingSize),
        itemCount: controller.history.length,
        itemBuilder: (context, index) {
          final item = controller.history[index];
          return _buildHistoryCard(item, index);
        },
      );
    });
  }

  Widget _buildHistoryCard(dynamic item, int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: CustomColor.primaryLightColor.withOpacity(0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                item.date != null ? item.date!.substring(0, 10) : 'Unknown Date',
                style: TextStyle(
                  color: CustomColor.whiteColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 15.sp,
                ),
              ),
              InkWell(
                onTap: () => controller.deleteLook(index),
                child: Icon(Icons.delete, color: Colors.red, size: 20.sp),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            'Look: ${item.look}',
            style: TextStyle(
              color: CustomColor.cardLightTextColor,
              fontSize: 13.sp,
            ),
          ),
          Text(
            'Tone: ${item.tone}, ${item.undertone}',
            style: TextStyle(
              color: CustomColor.cardLightTextColor,
              fontSize: 13.sp,
            ),
          ),
          Text(
            'Occasion: ${item.occasion}',
            style: TextStyle(
              color: CustomColor.cardLightTextColor,
              fontSize: 13.sp,
            ),
          ),
          SizedBox(height: 12.h),
          PrimaryButton(
            title: 'View Look',
            onPressed: () {
              controller.selectedLook.value = item.look;
              controller.selectedTone.value = item.tone;
              controller.selectedUndertone.value = item.undertone;
              controller.selectedOccasion.value = item.occasion;
              controller.result.value = item.makeupLook;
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
