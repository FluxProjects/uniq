import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../controller/navigation/home/nail_art_generator_controller.dart';
import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/others/custom_back_button.dart';

class NailArtGeneratorScreen extends GetView<NailArtGeneratorController> {
  const NailArtGeneratorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<NailArtGeneratorController>()) {
      Get.put(NailArtGeneratorController());
    }

    return Scaffold(
      backgroundColor: CustomColor.blackColor,
      appBar: PrimaryAppBar(
        appBar: AppBar(),
        title: TitleHeading2Widget(
          text: controller.viewingHistory.value ? 'Design History' : 'Nail Art Generator',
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
        } else if (controller.designs.isEmpty) {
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
            'https://api.a0.dev/assets/image?text=colorful%20nail%20art%20flatlay%20on%20black%20background%20professional%20lighting&aspect=16:9',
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
          text: 'Create Custom Nail Designs',
          color: CustomColor.whiteColor,
          fontWeight: FontWeight.bold,
        ),
        verticalSpace(Dimensions.heightSize * 0.5),
        TitleHeading4Widget(
          text:
              'Select your preferences and let our AI inspire your next manicure',
          color: CustomColor.whiteColor.withOpacity(0.6),
        ),
        verticalSpace(Dimensions.heightSize * 2),

        _sectionTitle('Occasion'),
        _buildGrid(controller.occasions, controller.selectedOccasion),

        _sectionTitle('Colour Palette'),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white10),
          ),
          child: TextField(
            controller: controller.paletteController,
            cursorColor: CustomColor.primaryLightColor,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'e.g. pastel pink, mint green, gold',
              hintStyle: TextStyle(color: Colors.white.withOpacity(0.3)),
              border: InputBorder.none,
            ),
          ),
        ),
        verticalSpace(Dimensions.heightSize),

        _sectionTitle('Nail Shape'),
        _buildGrid(controller.shapes, controller.selectedShape),

        _sectionTitle('Skill Level'),
        _buildGrid(controller.skillLevels, controller.selectedSkill),

        verticalSpace(Dimensions.heightSize * 3),

        Obx(() {
          final isGenerating = controller.isGenerating.value;
          return PrimaryButton(
            title: isGenerating ? 'Generating...' : 'Generate Designs',
            onPressed: isGenerating ? () {} : controller.generateDesigns,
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
      runSpacing: 6.h,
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
    return ListView(
      padding: EdgeInsets.symmetric(
        horizontal: 8.w,
        vertical: Dimensions.paddingSize,
      ),
      children: [
        TitleHeading1Widget(
          text: 'AI Nail Art Ideas',
          color: CustomColor.whiteColor,
          fontWeight: FontWeight.bold,
        ),
        verticalSpace(4),
        TitleHeading4Widget(
          text:
              'Designs tailored for a ${controller.selectedOccasion.value} look in ${controller.paletteController.text.trim()} colours',
          color: CustomColor.whiteColor.withOpacity(0.6),
        ),
        verticalSpace(Dimensions.heightSize * 2),

        // Design Cards
        ...controller.designs.map((design) => _designCard(design)),

        verticalSpace(Dimensions.heightSize),

        PrimaryButton(
          title: 'Save to Beauty Diary',
          onPressed: controller.saveDesigns,
          buttonColor: CustomColor.primaryLightColor,
          borderColor: CustomColor.primaryLightColor,
          buttonTextColor: CustomColor.blackColor,
        ),
        verticalSpace(12),
        PrimaryButton(
          title: 'Start Over',
          onPressed: controller.reset,
          buttonColor: Colors.transparent,
          borderColor: CustomColor.primaryLightColor,
          buttonTextColor: CustomColor.primaryLightColor,
        ),
        verticalSpace(Dimensions.heightSize * 2),
      ],
    );
  }

  Widget _designCard(dynamic design) {
    final imgUrl =
        'https://api.a0.dev/assets/image?text=${Uri.encodeComponent(design.imagePrompt)}&aspect=1:1';

    return Container(
      margin: EdgeInsets.only(bottom: Dimensions.heightSize * 2),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(Dimensions.radius * 2),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(Dimensions.radius * 1.6),
            child: Image.network(
              imgUrl,
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 220,
                color: Colors.grey[800],
                child: const Icon(Icons.image, color: Colors.white24, size: 50),
              ),
            ),
          ),
          verticalSpace(12),
          TitleHeading3Widget(
            text: design.title,
            color: CustomColor.whiteColor,
            fontWeight: FontWeight.bold,
          ),
          verticalSpace(4),
          Text(
            design.description,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
              height: 1.4,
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
                'No Saved Designs',
                style: TextStyle(
                  color: CustomColor.whiteColor,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Your saved nail art designs will appear here',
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
                onTap: () => controller.deleteDesign(index),
                child: Icon(Icons.delete, color: Colors.red, size: 20.sp),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            'Occasion: ${item.occasion}',
            style: TextStyle(
              color: CustomColor.cardLightTextColor,
              fontSize: 13.sp,
            ),
          ),
          Text(
            'Colors: ${item.colorPalette}',
            style: TextStyle(
              color: CustomColor.cardLightTextColor,
              fontSize: 13.sp,
            ),
          ),
          Text(
            '${item.designs.length} design ideas',
            style: TextStyle(
              color: CustomColor.cardLightTextColor,
              fontSize: 13.sp,
            ),
          ),
          SizedBox(height: 12.h),
          PrimaryButton(
            title: 'View Designs',
            onPressed: () {
              controller.selectedOccasion.value = item.occasion;
              controller.selectedShape.value = item.shape;
              controller.selectedSkill.value = item.skillLevel;
              controller.paletteController.text = item.colorPalette;
              controller.designs.assignAll(item.designs);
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
