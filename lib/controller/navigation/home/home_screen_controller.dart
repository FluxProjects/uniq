import 'package:uniq/model/schedule_book/schedule_check.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';

import '../../../backend/local_storage/local_storage.dart';
import '../../../backend/services/dashboard/dashboard_api_services.dart';
import '../../../backend/model/check_schedule_model.dart';
import '../../../backend/model/home/parlour_checkout_model.dart';
import '../../../backend/model/home/parlour_list_model.dart';
import '../../../backend/model/home/schedule_service_model.dart';
import '../../../backend/model/home/search_parlour_model.dart';
import '../../../backend/model/home/services_data_model.dart';
import '../../../backend/services/api_services.dart';
import '../../../model/schedule_book/schedule_book_model.dart';
import '../../../routes/routes.dart';
import '../../../utils/basic_screen_imports.dart';

import '../../../backend/utils/custom_snackbar.dart';
import '../../../backend/services/location_service.dart';
import 'package:geolocator/geolocator.dart'; // For Position type

import '../../../views/dashboard/home/parlour_list/parlour_list_screen.dart';

class HomeScreenController extends GetxController {
  RxInt selectedInfo = 0.obs;

  var selectedDate = DateTime.now().obs;
  List<String> area = [];
  RxString selectArea = "Search".obs;
  final areaController = TextEditingController();
  RxInt index = 0.obs;
  RxBool isVisibility = false.obs;
  final messageController = TextEditingController();
  RxInt slotIndex = 0.obs;
  RxBool available = false.obs;
  RxBool isPresentDate = false.obs;

  @override
  void onInit() {
    super.onInit();
    Get.put(LocationService()); // Initialize service

    getParlourListProcess()
        .then((value) {
          calculateDistances(); // Calculate distances after fetching list
          return getScheduleAndServiceProcess();
        })
        .then((v) => getServiceData());
  }

  @override
  void onClose() {
    areaController.dispose();
    messageController.dispose();
    super.onClose();
  }

  // Location and Distance Logic
  Position? currentUserPosition;
  final RxBool isDistanceLoading = false.obs;

  Future<void> calculateDistances() async {
    isDistanceLoading.value = true;
    update();

    final locationService = LocationService.to;
    currentUserPosition = await locationService.getUserLocation();

    if (currentUserPosition != null && _parlourListModel != null) {
      for (var parlour in _parlourListModel!.data.parlourList) {
        // Skip if already calculated
        if (parlour.distance != null) continue;

        // Geocode address to get coordinates if missing
        if (parlour.latitude == null || parlour.longitude == null) {
          try {
            // Basic address cleaning if needed, otherwise pass directly
            final location = await locationService.getCoordinatesFromAddress(
              parlour.address,
            );
            if (location != null) {
              parlour.latitude = location.latitude;
              parlour.longitude = location.longitude;
            }
          } catch (e) {
            debugPrint('Error geocoding ${parlour.name}: $e');
          }
        }

        // Calculate distance if we have coordinates
        if (parlour.latitude != null && parlour.longitude != null) {
          parlour.distance = locationService.calculateDistanceString(
            currentUserPosition!.latitude,
            currentUserPosition!.longitude,
            parlour.latitude!,
            parlour.longitude!,
          );
        }
      }
    }

    isDistanceLoading.value = false;
    update();
  }

  final List<Item> serviceList = [];

  final List<FaIconData> icons = [
    FontAwesomeIcons.scissors,
    FontAwesomeIcons.planeDeparture,
    FontAwesomeIcons.scissors,
    // ignore: deprecated_member_use
    FontAwesomeIcons.female,
    FontAwesomeIcons.briefcaseMedical,
    FontAwesomeIcons.palette,
    // ignore: deprecated_member_use
    FontAwesomeIcons.grin,
    FontAwesomeIcons.spa,
  ];

  RxInt isCategorySelected = 0.obs;
  RxInt isPriceSelected = 0.obs;
  RxInt isSpecialistTypeSelected = 0.obs;

  RxString selectedCategory = ''.obs;
  RxString selectedPrice = ''.obs;
  RxString selectedSpecialistType = ''.obs;

  //schedule book
  final List<ScheduleBookModel> type = [];
  RxInt isTypeSelected = 0.obs;
  RxString selectedType = ''.obs;

  RxInt isSpecialistSelected = 0.obs;

  final List<String> availableSlot = [];
  List<int> scheduleId = [];
  final List<int> maxClientList = [];

  RxInt isAvailableSlotSelected = (-1).obs;
  RxString selectedAvailableSlot = ''.obs;

  ///* Helper to get selected parlour safely
  ParlourList? get selectedParlour {
    var storedId = LocalStorage.getParlourId();
    if (_parlourListModel == null) return null;

    if (storedId == 0 && _parlourListModel!.data.parlourList.isNotEmpty) {
      return _parlourListModel!.data.parlourList.first;
    }

    if (_parlourListModel!.data.parlourList.isEmpty) return null;

    try {
      return _parlourListModel!.data.parlourList.firstWhere(
        (element) => element.id == storedId,
        orElse: () => _parlourListModel!.data.parlourList.first,
      );
    } catch (e) {
      return null;
    }
  }

  final RxList<String> selectedParlourOffDays = <String>[].obs;

  void addOffDays(String offDaysRaw) {
    selectedParlourOffDays.value = offDaysRaw
        .split(',')
        .map((e) => e.trim())
        .toList();
  }

  Future<void> selectDate() async {
    // Find a valid initial date (not an off day)
    DateTime initial = DateTime.now();
    while (selectedParlourOffDays.contains(
      DateFormat('EEEE').format(initial),
    )) {
      initial = initial.add(Duration(days: 1));
    }

    final DateTime? picked = await showDatePicker(
      context: Get.context!,
      initialDate: initial,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(
        Duration(days: selectedParlour?.numberOfDates ?? 0),
      ),
      selectableDayPredicate: (DateTime date) {
        final formatted = DateFormat('EEEE').format(date); // Monday, etc.
        return !selectedParlourOffDays.contains(formatted);
      },
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: ColorScheme.dark(
              primary: CustomColor.primaryLightColor,
              onPrimary: CustomColor.whiteColor,
              surface: CustomColor.blackColor,
              onSurface: CustomColor.whiteColor,
            ),
            dialogBackgroundColor: CustomColor.blackColor,
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != selectedDate.value) {
      selectedDate.value = picked;
      available.value = false;
      isAvailableSlotSelected.value = -1;

      checkScheduleProcess(
        DateFormat('dd MMMM, yyyy').format(selectedDate.value),
      );

      DateTime now = DateTime.now();
      int dayOfMonth = now.day;

      if (int.parse(DateFormat('dd').format(selectedDate.value)) > dayOfMonth) {
        isPresentDate.value = true;
        debugPrint(DateFormat('dd').format(selectedDate.value));
        debugPrint("working");
      } else {
        isPresentDate.value = false;
      }
    }
  }

  void goToNotificationScreen() {
    Get.toNamed(Routes.notificationScreen);
  }

  void goToScheduleBookScreen() {
    Get.toNamed(Routes.scheduleBookScreen);
  }

  ///* api method

  /// >> set loading process & parlour Info Model
  final _isLoading = false.obs;
  ParlourListModel? _parlourListModel;

  bool get isLoading => _isLoading.value;

  ParlourListModel? get parlourListModel => _parlourListModel;

  ///* Get profile info api process
  Future<ParlourListModel?> getParlourListProcess() async {
    _isLoading.value = true;
    update();
    await DashboardApiServices.getParlourListApi()
        .then((value) {
          if (value != null) {
            _parlourListModel = value;
            _setData(_parlourListModel!);
          }
          _isLoading.value = false;
          update();
        })
        .catchError((onError) {
          log.e(onError);
        });
    _isLoading.value = false;
    update();
    return _parlourListModel;
  }

  void _setData(ParlourListModel profileModel) {
    var data = profileModel.data;
    for (int i = 0; i < data.area.length; i++) {
      area.add(data.area[i].name);
    }
  }

  /// >> set loading process & profile update model
  final _isUpdateLoading = false.obs;
  bool get isUpdateLoading => _isUpdateLoading.value;
  SearchParlourModel? _searchParlourModel;

  SearchParlourModel? get searchParlourModel => _searchParlourModel;

  Future<SearchParlourModel?> searchParlourProcess() async {
    _isUpdateLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {
      "area": index.value,
      "name": areaController.text,
    };

    await DashboardApiServices.searchParlourApi(body: inputBody)
        .then((value) {
          if (value != null) {
            _searchParlourModel = value;
            isVisibility.value = true;
          } else {
            isVisibility.value = false;
          }
          update();
        })
        .catchError((onError) {
          log.e(onError);
          isVisibility.value = false;
        });

    _isUpdateLoading.value = false;
    update();
    return _searchParlourModel;
  }

  /// >> set loading process & parlour Info Model
  final _isServiceLoading = false.obs;
  bool get isServiceLoading => _isServiceLoading.value;
  ScheduleAndServiceModel? _scheduleAndServiceModel;

  ScheduleAndServiceModel get scheduleAndServiceModel =>
      _scheduleAndServiceModel!;

  ///* Get profile info api process
  Future<ScheduleAndServiceModel?> getScheduleAndServiceProcess() async {
    _isServiceLoading.value = true;
    update();
    await DashboardApiServices.getParlourService()
        .then((value) {
          _scheduleAndServiceModel = value!;
          var data = scheduleAndServiceModel.data.parlourHasService;
          var data2 = scheduleAndServiceModel.data.parlourHasSchedule;

          type.clear();
          availableSlot.clear();
          scheduleId.clear();
          maxClientList.clear();
          available.value = false;
          isAvailableSlotSelected.value = -1;
          selectedIndices.clear();

          for (int i = 0; i < data.length; i++) {
            if (data[i].parlourListId == selectedParlour?.id) {
              type.add(
                ScheduleBookModel(
                  type: data[i].serviceName,
                  price: data[i].price,
                ),
              );
            }
          }

          for (int index = 0; index < data2.length; index++) {
            if (data2[index].parlourListId == selectedParlour?.id) {
              availableSlot.add(
                "${data2[index].fromTime} - ${data2[index].toTime}",
              );
              scheduleId.add(data2[index].id);
              maxClientList.add(data2[index].maxClient);
            }
          }

          _isServiceLoading.value = false;
          update();
        })
        .catchError((onError) {
          log.e(onError);
        });
    _isServiceLoading.value = false;
    update();
    return _scheduleAndServiceModel;
  }

  /// >> set loading process & checkout model
  final _isCheckoutLoading = false.obs;
  CheckoutModel? _checkoutModel;

  double price = 0;
  List<String> services = [];

  /// >> get loading process & checkout model
  bool get isCheckoutLoading => _isCheckoutLoading.value;

  CheckoutModel? get checkoutModel => _checkoutModel;

  Future<CheckoutModel?> checkoutParlourProcess() async {
    _isCheckoutLoading.value = true;
    update();

    if (_parlourListModel == null) {
      CustomSnackBar.error("Salon information not found");
      _isCheckoutLoading.value = false;
      update();
      return null;
    }

    price = 0;
    services.clear();

    var data = _parlourListModel!.data.parlourList;
    for (int index = 0; index < selectedIndices.length; index++) {
      price = price + double.parse(type[selectedIndices[index]].price);
      services.add(type[selectedIndices[index]].type);
    }
    debugPrint("🎸🎸🎸🎸 $price");
    if (isAvailableSlotSelected.value == -1) {
      CustomSnackBar.error("Please select a time slot");
      _isCheckoutLoading.value = false;
      update();
      return null;
    }
    Map<String, dynamic> inputBody = {
      "parlour": selectedParlour?.slug,
      "price": price,
      "service": services,
      "date": DateFormat('dd MMMM, yyyy').format(selectedDate.value),
      "schedule": scheduleId[isAvailableSlotSelected.value],
      "message": messageController.text,
    };
    await DashboardApiServices.parlourCheckoutApi(body: inputBody)
        .then((value) {
          _checkoutModel = value;
          if (_checkoutModel != null) {
            Get.toNamed(Routes.appointmentPreviewScreen);
          }
          update();
        })
        .catchError((onError) {
          log.e(onError);
        });

    _isCheckoutLoading.value = false;
    update();
    return _checkoutModel;
  }

  ///for toggle in type
  final RxList<int> selectedIndices = <int>[].obs;

  void toggleSelection(int index) {
    if (selectedIndices.contains(index)) {
      selectedIndices.remove(index);
    } else {
      selectedIndices.add(index);
    }
  }

  List<ScheduleCheckBookModel> scheduleModelList = [];

  /// >> set loading process & profile update model
  final _isScheduleLoading = false.obs;
  bool get isScheduleLoading => _isScheduleLoading.value;
  CheckScheduleModel? _checkScheduleModel;
  var selectIndex = 100.obs;

  CheckScheduleModel? get checkScheduleModel => _checkScheduleModel;

  Future<CheckScheduleModel?> checkScheduleProcess(String date) async {
    _isScheduleLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {"date": date};

    await DashboardApiServices.checkScheduleApi(body: inputBody)
        .then((value) {
          if (value != null) {
            _checkScheduleModel = value;

            var data = _checkScheduleModel!.data.data;
            scheduleModelList.clear();
            selectIndex.value = 100;
            for (int i = 0; i < data.length; i++) {
              scheduleModelList.add(
                ScheduleCheckBookModel(
                  id: data[i].scheduleId.toString(),
                  total: data[i].total.toString(),
                ),
              );
            }
            for (int i = 0; i < scheduleId.length; i++) {
              for (int j = 0; j < scheduleModelList.length; j++) {
                if (scheduleId[i].toString() == scheduleModelList[j].id) {
                  if (maxClientList[i] == int.parse(scheduleModelList[j].total)) {
                    selectIndex.value = i;
                  }
                }
              }
            }
          }
          update();
        })
        .catchError((onError) {
          log.e(onError);
        });

    _isScheduleLoading.value = false;
    update();
    return _checkScheduleModel;
  }

  // Get service data
  final _isServiceDataLoading = false.obs;
  bool get isServiceDataLoading => _isServiceDataLoading.value;

  ServicesDataModel? _servicesDataModel;
  ServicesDataModel get servicesDataModel => _servicesDataModel!;

  ///* Get Services data api process
  Future<ServicesDataModel?> getServiceData() async {
    _isServiceDataLoading.value = true;
    update();
    await DashboardApiServices.getServicesDataApi()
        .then((value) {
          if (value != null) {
            _servicesDataModel = value;
            var serviceData = _servicesDataModel!.data.items;
            serviceList.assignAll(serviceData);
          }

          _isServiceDataLoading.value = false;
          update();
        })
        .catchError((onError) {
          log.e(onError);
        });
    _isServiceDataLoading.value = false;
    update();
    return _servicesDataModel;
  }

  // Filter Logic
  final RxList<ParlourList> filteredParlours = <ParlourList>[].obs;
  final RxBool isFilteredByService = false.obs;
  String selectedServiceName = '';

  void filterParlours(String serviceName, String categorySlug) async {
    selectedServiceName = serviceName;
    isFilteredByService.value = true;
    filteredParlours.clear();

    _isLoading.value = true;
    update();

    await DashboardApiServices.getParlourListByCategoryApi(categorySlug)
        .then((value) {
          if (value != null) {
            filteredParlours.assignAll(value.data.parlourList);
          }
          _isLoading.value = false;
          update();
        })
        .catchError((onError) {
          log.e(onError);
          _isLoading.value = false;
          update();
        });

    Get.toNamed(Routes.parlourListScreen);
  }

  void clearFilter() {
    isFilteredByService.value = false;
    selectedServiceName = '';
    filteredParlours.clear();
    isVisibility.value = false;
    areaController.clear();
  }
}
