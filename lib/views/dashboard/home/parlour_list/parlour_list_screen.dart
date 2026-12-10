import '../../../../backend/utils/custom_loading_api.dart';
import '../../../../controller/navigation/bottom_navbar_controller.dart';
import '../../../../backend/local_storage/local_storage.dart';
import '../../../../controller/navigation/home/home_screen_controller.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/home_screen/parlour_card_widget.dart';
import '../../../../widgets/navigation/bottom_navigation_menu.dart';
import '../../../../widgets/others/custom_back_button.dart';

class ParlourListScreen extends StatefulWidget {
  const ParlourListScreen({super.key});

  @override
  State<ParlourListScreen> createState() => _ParlourListScreenState();
}

class _ParlourListScreenState extends State<ParlourListScreen> {
  late HomeScreenController controller;
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    controller = Get.isRegistered<HomeScreenController>()
        ? Get.find<HomeScreenController>()
        : Get.put(HomeScreenController(), permanent: true);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (pop, value) async {
        controller.clearFilter();
        btmController.selectedIndex.value = 0;
      },
      child: Scaffold(
        backgroundColor: CustomColor.blackColor,
        appBar: PrimaryAppBar(
          appBar: AppBar(),
          leading: CustomBackButton(
            onTap: () {
              controller.clearFilter();
              btmController.selectedIndex.value = 0;
              Get.back();
            },
          ),
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.content_cut, color: CustomColor.primaryLightColor),
              horizontalSpace(Dimensions.widthSize),
              Flexible(
                child: Obx(() => TitleHeading2Widget(
                  text: controller.isFilteredByService.value
                      ? 'Salons for ${controller.selectedServiceName}'
                      : 'Salon Bookings',
                  color: CustomColor.primaryLightColor,
                  fontWeight: FontWeight.bold,
                  maxLines: 1,
                  textOverflow: TextOverflow.ellipsis,
                )),
              ),
            ],
          ),
          backgroundColor: CustomColor.transparentColor,
          elevation: 0,
          autoLeading: false,
          appbarColor: CustomColor.transparentColor,
        ),
        bottomNavigationBar: buildBottomNavigationMenu(context, btmController),
        body: Obx(
          () => controller.isLoading || controller.isUpdateLoading
              ? const CustomLoadingAPI()
              : _bodyWidget(context),
        ),
      ),
    );
  }

  Widget _bodyWidget(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.w)
                .copyWith(top: Dimensions.heightSize * 0.5),
            child: _searchWidget(),
          ),
          verticalSpace(Dimensions.heightSize * 0.5),
          Expanded(child: _serviceListWidget()),
        ],
      ),
    );
  }

  Widget _serviceListWidget() {
    return Obx(() {
      final int itemCount = controller.isFilteredByService.value
          ? controller.filteredParlours.length
          : (controller.isVisibility.value
                ? controller.searchParlourModel?.data.length ?? 0
                : controller.parlourListModel?.data.parlourList.length ?? 0);

      return ListView.builder(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.only(
          bottom: Dimensions.paddingSize * 4,
          left: 8.w,
          right: 8.w,
        ),
        itemCount: itemCount,
        itemBuilder: (BuildContext context, int index) {
          final dynamic parlour = controller.isFilteredByService.value
              ? controller.filteredParlours[index]
              : (controller.isVisibility.value
                    ? controller.searchParlourModel!.data[index]
                    : controller.parlourListModel!.data.parlourList[index]);

          var imagePath =
              "${controller.parlourListModel!.data.parlourImagePath.baseUrl}/${controller.parlourListModel!.data.parlourImagePath.pathLocation}";

          return ParlourCardWidget(
            onTap: () async {
              LocalStorage.saveParlourId(id: parlour.id);
              await controller.getScheduleAndServiceProcess();
              Get.toNamed(Routes.scheduleBookScreen);
            },
            image: "$imagePath/${parlour.image}",
            parlourName: parlour.name,
            speciality: parlour.speciality,
            rating: "4.8",
            distance: parlour.distance ?? "...",
          );
        },
      );
    });
  }

  Widget _searchWidget() {
    return PrimaryTextInputWidget(
      controller: searchController,
      hintText: 'Search salons...',
      borderColor: CustomColor.primaryLightColor,
      color: CustomColor.whiteColor.withOpacity(0.05),
      onChanged: (value) {
        controller.areaController.text = value;
        if (value.isEmpty) {
          controller.isVisibility.value = false;
        }
      },
      onFieldSubmitted: (value) {
        if (value.isNotEmpty) {
          controller.searchParlourProcess();
        } else {
          controller.isVisibility.value = false;
        }
      },
      suffixIcon: InkWell(
        onTap: () {
          if (searchController.text.isNotEmpty) {
            controller.areaController.text = searchController.text;
            controller.searchParlourProcess();
          } else {
            controller.isVisibility.value = false;
          }
        },
        child: Icon(Icons.search, color: CustomColor.primaryLightColor),
      ),
    );
  }
}
