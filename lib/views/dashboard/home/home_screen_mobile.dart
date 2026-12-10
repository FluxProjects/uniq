import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../backend/utils/custom_loading_api.dart';
import '../../../controller/navigation/home/home_screen_controller.dart';
import '../../../utils/basic_screen_imports.dart';
import '../../../utils/service_icon_mapper.dart';
import '../../../widgets/others/gradient_background_widget.dart';

class HomeScreenMobile extends StatelessWidget {
  HomeScreenMobile({super.key});

  final controller = Get.put(HomeScreenController(), permanent: true);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () =>
          controller.isLoading ||
              controller.isServiceDataLoading ||
              controller.isServiceLoading
          ? const CustomLoadingAPI()
          : _bodyWidget(context),
    );
  }

  Widget _bodyWidget(BuildContext context) {
    return GradientBackgroundWidget(
      child: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            controller.getParlourListProcess();
            controller.getScheduleAndServiceProcess();
            controller.getServiceData();
          },
          child: ListView(
            padding: EdgeInsets.symmetric(
              horizontal: Dimensions.paddingSize * 0.8,
              vertical: Dimensions.paddingSize * 0.5,
            ),
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              TitleHeading2Widget(
                text: Strings.serviceItem.tr,
                fontWeight: FontWeight.bold,
                padding: EdgeInsets.only(
                  bottom: Dimensions.heightSize * 0.8,
                  top: Dimensions.heightSize * 0.3,
                ),
              ),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: controller.serviceList.length,
                itemBuilder: (context, index) {
                  var item = controller.serviceList[index];
                  return GestureDetector(
                    onTap: () {
                      controller.filterParlours(item.title, item.id);
                    },
                    child: Container(
                      padding: EdgeInsets.all(Dimensions.paddingSize * 0.15),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(
                          Dimensions.radius * 0.6,
                        ),
                        border: Border.all(
                          color: CustomColor.primaryLightColor.withOpacity(0.6),
                          width: 1.0,
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          FaIcon(
                            getServiceIcon(item.title),
                            size: 32.sp,
                            color: CustomColor.primaryLightColor,
                          ),
                          verticalSpace(Dimensions.heightSize * 0.4),
                          Flexible(
                            child: TitleHeading5Widget(
                              text: item.title,
                              fontWeight: FontWeight.w500,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              textOverflow: TextOverflow.ellipsis,
                              fontSize: 13.sp,
                              color: CustomColor.primaryLightColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Old widgets removed as per requirement
  // _serviceItemWidget
  // _popularExpertTextWidget
  // _serviceListWidget
}
