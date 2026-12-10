import '../../../../controller/navigation/home/ai_beauty_controller.dart';
import '../../../../utils/basic_screen_imports.dart';

class AIBeautyScreen extends StatelessWidget {
  final controller = Get.put(AIBeautyController());

  AIBeautyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.blackColor,
      appBar: PrimaryAppBar(
        appBar: AppBar(),
        title: TitleHeading2Widget(
          text: 'AI-Powered Beauty Tools',
          fontWeight: FontWeight.bold,
          color: CustomColor.primaryLightColor,
          textAlign: TextAlign.center,
          maxLines: 1,
          textOverflow: TextOverflow.ellipsis,
        ),
        backgroundColor: CustomColor.transparentColor,
        elevation: 0,
        autoLeading: true,
        appbarColor: CustomColor.transparentColor,
      ),
      body: Stack(
        children: [
          Padding(
            padding: EdgeInsets.only(top: Dimensions.heightSize),
            child: _bodyWidget(context),
          ),
          _floatingAssistantButton(context),
        ],
      ),
    );
  }

  Widget _bodyWidget(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.only(
        left: 8.w,
        right: 8.w,
        top: Dimensions.paddingSize,
        bottom: Dimensions.heightSize * 10,
      ), // Extra space for FAB
      physics: const BouncingScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 0.85,
      ),
      itemCount: controller.beautyTools.length,
      itemBuilder: (context, index) {
        final tool = controller.beautyTools[index];
        return _toolCard(tool);
      },
    );
  }

  Widget _toolCard(BeautyToolModel tool) {
    return GestureDetector(
      onTap: () => controller.handleToolPress(tool.id),
      child: Container(
        padding: EdgeInsets.all(4.r),
        decoration: BoxDecoration(
          color: CustomColor.blackColor.withOpacity(0.5),
          borderRadius: BorderRadius.circular(Dimensions.radius * 0.8),
          border: Border.all(
            color: CustomColor.primaryLightColor.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 36.h,
              height: 36.h,
              decoration: BoxDecoration(
                color: tool.color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(Dimensions.radius * 0.6),
                border: Border.all(
                  color: tool.color.withOpacity(0.4),
                  width: 1.0,
                ),
              ),
              child: Center(
                child: Icon(tool.icon, color: tool.color, size: 18.sp),
              ),
            ),
            verticalSpace(Dimensions.heightSize * 0.4),
            Flexible(
              child: TitleHeading5Widget(
                text: tool.title,
                fontWeight: FontWeight.w500,
                color: CustomColor.whiteColor,
                textAlign: TextAlign.center,
                fontSize: 10.sp,
                maxLines: 2,
                textOverflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _floatingAssistantButton(BuildContext context) {
    return Positioned(
      right: 20,
      bottom: 30,
      child: GestureDetector(
        onTap: () {
          Get.toNamed('/beautyCoachScreen');
        },
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [Color(0xFFD4AF37), Color(0xFFFFD700)],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: const Center(
            child: Icon(
              Icons.face_retouching_natural,
              color: Colors.black,
              size: 28,
            ),
          ),
        ),
      ),
    );
  }
}
