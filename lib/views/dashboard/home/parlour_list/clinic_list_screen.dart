import '/backend/utils/custom_loading_api.dart';
import '/controller/navigation/bottom_navbar_controller.dart';
import '../../../../backend/local_storage/local_storage.dart';
import '../../../../controller/navigation/home/clinic_home_screen_controller.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/home_screen/clinic_card_widget.dart';
import '../../../../widgets/navigation/bottom_navigation_menu.dart';
import '../../../../widgets/others/custom_back_button.dart';

class ClinicListScreen extends StatefulWidget {
  const ClinicListScreen({super.key});

  @override
  State<ClinicListScreen> createState() => _ClinicListScreenState();
}

class _ClinicListScreenState extends State<ClinicListScreen> {
  late ClinicHomeScreenController controller;
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    controller = Get.isRegistered<ClinicHomeScreenController>()
        ? Get.find<ClinicHomeScreenController>()
        : Get.put(ClinicHomeScreenController(), permanent: true);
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
              Icon(Icons.local_hospital, color: CustomColor.primaryLightColor),
              horizontalSpace(Dimensions.widthSize),
              Flexible(
                child: Obx(() => TitleHeading2Widget(
                  text: controller.isFilteredByService.value
                      ? 'Clinics for ${controller.selectedServiceName}'
                      : 'Clinic Bookings',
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
      controller.isFilteredByService.value;
      if (controller.clinicListModel == null) return const SizedBox();
      final int itemCount = controller.isFilteredByService.value
          ? controller.filteredClinics.length
          : (controller.isVisibility.value
                ? controller.searchClinicModel?.data.length ?? 0
                : controller.clinicListModel?.data.clinicList.length ?? 0);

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
          final dynamic clinic = controller.isFilteredByService.value
              ? controller.filteredClinics[index]
              : (controller.isVisibility.value
                    ? controller.searchClinicModel!.data[index]
                    : controller.clinicListModel!.data.clinicList[index]);

          var imagePath =
              "${controller.clinicListModel!.data.clinicImagePath.baseUrl}/${controller.clinicListModel!.data.clinicImagePath.pathLocation}";

          return ClinicCardWidget(
            onTap: () async {
              LocalStorage.saveClinicId(id: clinic.id);
              await controller.getClinicScheduleAndServiceProcess();
              Get.toNamed(
                Routes.clinicScheduleBookScreen,
                arguments: {'offDays': clinic.offDays},
              );
            },
            image: "$imagePath/${clinic.image}",
            clinicName: clinic.name,
            speciality: clinic.speciality,
            rating: "4.8",
            distance: clinic.distance ?? "...",
          );
        },
      );
    });
  }

  Widget _searchWidget() {
    return PrimaryTextInputWidget(
      controller: searchController,
      hintText: 'Search clinics...',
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
          controller.searchClinicProcess();
        } else {
          controller.isVisibility.value = false;
        }
      },
      suffixIcon: InkWell(
        onTap: () {
          if (searchController.text.isNotEmpty) {
            controller.areaController.text = searchController.text;
            controller.searchClinicProcess();
          } else {
            controller.isVisibility.value = false;
          }
        },
        child: Icon(Icons.search, color: CustomColor.primaryLightColor),
      ),
    );
  }
}
