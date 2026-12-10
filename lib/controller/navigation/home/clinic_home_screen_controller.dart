import 'package:uniq/model/schedule_book/schedule_check.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';

import '../../../backend/local_storage/local_storage.dart';
import '../../../backend/services/dashboard/clinic_api_services.dart';
import '../../../backend/model/clinic/check_clinic_schedule_model.dart';
import '../../../backend/model/clinic/clinic_checkout_model.dart';
import '../../../backend/model/clinic/clinic_list_model.dart';
import '../../../backend/model/clinic/clinic_schedule_service_model.dart';
import '../../../backend/model/clinic/search_clinic_model.dart';
import '../../../backend/model/clinic/clinic_services_data_model.dart';
import '../../../backend/services/api_services.dart';
import '../../../model/schedule_book/schedule_book_model.dart';
import '../../../routes/routes.dart';
import '../../../utils/basic_screen_imports.dart';

import '../../../backend/utils/custom_snackbar.dart';
import '../../../backend/services/location_service.dart';
import 'package:geolocator/geolocator.dart'; // For Position type

import '../../../views/dashboard/home/parlour_list/clinic_list_screen.dart';

class ClinicHomeScreenController extends GetxController {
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
    // Initialize service if not already put (it might be putative singleton but let's be safe)
    if (!Get.isRegistered<LocationService>()) {
      Get.put(LocationService());
    }

    getClinicListProcess()
        .then((value) {
          calculateDistances();
          return getClinicScheduleAndServiceProcess();
        })
        .then((v) => getClinicServiceData());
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

    try {
      final locationService = LocationService.to;
      currentUserPosition = await locationService.getUserLocation();

      if (currentUserPosition != null && _clinicListModel != null) {
        for (var clinic in _clinicListModel!.data.clinicList) {
          if (clinic.distance != null) continue;

          if (clinic.latitude == null || clinic.longitude == null) {
            try {
              final location = await locationService.getCoordinatesFromAddress(
                clinic.address,
              );
              if (location != null) {
                clinic.latitude = location.latitude;
                clinic.longitude = location.longitude;
              }
            } catch (e) {
              debugPrint('Error geocoding ${clinic.name}: $e');
            }
          }

          if (clinic.latitude != null && clinic.longitude != null) {
            clinic.distance = locationService.calculateDistanceString(
              currentUserPosition!.latitude,
              currentUserPosition!.longitude,
              clinic.latitude!,
              clinic.longitude!,
            );
          }
        }
      }
    } catch (e) {
      debugPrint('calculateDistances error: $e');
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

  final RxList<String> selectedClinicOffDays = <String>[].obs;

  void addOffDays(String offDaysRaw) {
    selectedClinicOffDays.value = offDaysRaw
        .split(',')
        .map((e) => e.trim())
        .toList();
  }

  ///* Helper to get selected clinic safely
  ClinicList? get selectedClinic {
    var storedId = LocalStorage.getClinicId();
    if (_clinicListModel == null) return null;

    if (storedId == 0 && clinicListModel!.data.clinicList.isNotEmpty) {
      return clinicListModel!.data.clinicList.first;
    }

    if (clinicListModel!.data.clinicList.isEmpty) return null;

    try {
      return clinicListModel!.data.clinicList.firstWhere(
        (element) => element.id == storedId,
        orElse: () => clinicListModel!.data.clinicList.first,
      );
    } catch (e) {
      return null;
    }
  }

  Future<void> selectDate() async {
    if (selectedClinic == null) return;

    // Find a valid initial date (not an off day)
    DateTime initial = DateTime.now();
    while (selectedClinicOffDays.contains(DateFormat('EEEE').format(initial))) {
      initial = initial.add(Duration(days: 1));
    }

    final DateTime? picked = await showDatePicker(
      context: Get.context!,
      initialDate: initial,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(
        Duration(days: selectedClinic!.numberOfDates),
      ),
      selectableDayPredicate: (DateTime date) {
        final formatted = DateFormat('EEEE').format(date); // Monday, etc.
        return !selectedClinicOffDays.contains(formatted);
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

      checkClinicScheduleProcess(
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
    Get.toNamed(Routes.clinicScheduleBookScreen);
  }

  ///* api method

  /// >> set loading process & clinic Info Model
  final _isLoading = false.obs;
  ClinicListModel? _clinicListModel;

  bool get isLoading => _isLoading.value;

  ClinicListModel? get clinicListModel => _clinicListModel;

  ///* Get clinic list info api process
  Future<ClinicListModel?> getClinicListProcess() async {
    _isLoading.value = true;
    update();
    await ClinicApiServices.getClinicListApi()
        .then((value) {
          if (value != null) {
            _clinicListModel = value;
            _setData(_clinicListModel!);
          }
          _isLoading.value = false;
          update();
        })
        .catchError((onError) {
          log.e(onError);
        });
    _isLoading.value = false;
    update();
    return _clinicListModel;
  }

  void _setData(ClinicListModel model) {
    var data = model.data;
    area.clear();
    for (int i = 0; i < data.area.length; i++) {
      area.add(data.area[i].name);
    }
  }

  /// >> set loading process & search model
  final _isUpdateLoading = false.obs;
  bool get isUpdateLoading => _isUpdateLoading.value;
  SearchClinicModel? _searchClinicModel;

  SearchClinicModel? get searchClinicModel => _searchClinicModel;

  Future<SearchClinicModel?> searchClinicProcess() async {
    _isUpdateLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {
      "area": index.value,
      "name": areaController.text,
    };

    await ClinicApiServices.searchClinicApi(body: inputBody)
        .then((value) {
          if (value != null) {
            _searchClinicModel = value;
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
    return _searchClinicModel;
  }

  /// >> set loading process & clinic schedule service model
  final _isServiceLoading = false.obs;
  bool get isServiceLoading => _isServiceLoading.value;
  ClinicScheduleServiceModel? _clinicScheduleServiceModel;

  ClinicScheduleServiceModel? get clinicScheduleServiceModel =>
      _clinicScheduleServiceModel;

  ///* Get clinic schedule info api process
  Future<ClinicScheduleServiceModel?>
  getClinicScheduleAndServiceProcess() async {
    _isServiceLoading.value = true;
    update();
    await ClinicApiServices.getClinicService()
        .then((value) {
          _clinicScheduleServiceModel = value!;
          var data = clinicScheduleServiceModel!.data.clinicHasService;
          var data2 = clinicScheduleServiceModel!.data.clinicHasSchedule;

          type.clear();
          availableSlot.clear();
          scheduleId.clear();
          maxClientList.clear();
          available.value = false;
          isAvailableSlotSelected.value = -1;
          selectedIndices.clear();

          // Safety check
          if (selectedClinic != null) {
            for (int i = 0; i < data.length; i++) {
              if (data[i].clinicListId == selectedClinic!.id) {
                type.add(
                  ScheduleBookModel(
                    type: data[i].serviceName,
                    price: data[i].price,
                  ),
                );
              }
            }

            availableSlot.clear();
            scheduleId.clear();
            maxClientList.clear();
            for (int index = 0; index < data2.length; index++) {
              if (data2[index].clinicListId == selectedClinic!.id) {
                availableSlot.add(
                  "${data2[index].fromTime} - ${data2[index].toTime}",
                );
                scheduleId.add(data2[index].id);
                maxClientList.add(data2[index].maxClient);
              }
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
    return _clinicScheduleServiceModel;
  }

  /// >> set loading process & checkout model
  final _isCheckoutLoading = false.obs;
  ClinicCheckoutModel? _checkoutModel;

  double price = 0;
  List<String> services = [];

  /// >> get loading process & checkout model
  bool get isCheckoutLoading => _isCheckoutLoading.value;

  ClinicCheckoutModel? get checkoutModel => _checkoutModel;

  Future<ClinicCheckoutModel?> checkoutClinicProcess() async {
    _isCheckoutLoading.value = true;
    update();

    // Safety check
    if (selectedClinic == null) {
      CustomSnackBar.error("Clinic information not found");
      _isCheckoutLoading.value = false;
      update();
      return null;
    }

    price = 0;
    services.clear();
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
      "clinic": selectedClinic!.slug,
      "price": price,
      "service": services,
      "date": DateFormat('dd MMMM, yyyy').format(selectedDate.value),
      "schedule": scheduleId[isAvailableSlotSelected.value],
      "message": messageController.text,
    };
    await ClinicApiServices.clinicCheckoutApi(body: inputBody)
        .then((value) {
          _checkoutModel = value;
          if (_checkoutModel != null) {
            Get.toNamed(Routes.clinicAppointmentPreviewScreen);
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

  /// >> set loading process & schedule model
  final _isScheduleLoading = false.obs;
  bool get isScheduleLoading => _isScheduleLoading.value;
  CheckClinicScheduleModel? _checkScheduleModel;
  var selectIndex = 100.obs;

  CheckClinicScheduleModel? get checkScheduleModel => _checkScheduleModel;

  Future<CheckClinicScheduleModel?> checkClinicScheduleProcess(
    String date,
  ) async {
    _isScheduleLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {"date": date};

    await ClinicApiServices.checkClinicScheduleApi(body: inputBody)
        .then((value) {
          if (value != null) {
            _checkScheduleModel = value;

            var data = checkScheduleModel!.data.data;
            scheduleModelList.clear();
            for (int i = 0; i < data.length; i++) {
              scheduleModelList.add(
                ScheduleCheckBookModel(
                  id: data[i].scheduleId.toString(),
                  total: data[i].total.toString(),
                ),
              );
            }
            selectIndex.value = 100;
            for (int i = 0; i < scheduleId.length; i++) {
              for (int j = 0; j < scheduleModelList.length; j++) {
                if (scheduleId[i].toString() == scheduleModelList[j].id) {
                  if (maxClientList[i] ==
                      int.parse(scheduleModelList[j].total)) {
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
          isVisibility.value = false;
        });

    _isScheduleLoading.value = false;
    update();
    return _checkScheduleModel;
  }

  // Get service data
  final _isServiceDataLoading = false.obs;
  bool get isServiceDataLoading => _isServiceDataLoading.value;

  ClinicServicesDataModel? _clinicServicesDataModel;
  ClinicServicesDataModel? get clinicServicesDataModel =>
      _clinicServicesDataModel;

  ///* Get Services data api process
  Future<ClinicServicesDataModel?> getClinicServiceData() async {
    _isServiceDataLoading.value = true;
    update();
    await ClinicApiServices.getClinicServicesDataApi()
        .then((value) {
          if (value != null) {
            _clinicServicesDataModel = value;
            var serviceData = _clinicServicesDataModel!.data.items;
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
    return _clinicServicesDataModel;
  }

  // Filter Logic
  final RxList<ClinicList> filteredClinics = <ClinicList>[].obs;
  final RxBool isFilteredByService = false.obs;
  String selectedServiceName = '';

  void filterClinics(String serviceName, String categorySlug) async {
    selectedServiceName = serviceName;
    isFilteredByService.value = true;
    filteredClinics.clear();

    _isLoading.value = true;
    update();

    await ClinicApiServices.getClinicListByCategoryApi(categorySlug)
        .then((value) {
          if (value != null) {
            filteredClinics.assignAll(value.data.clinicList);
          }
          _isLoading.value = false;
          update();
        })
        .catchError((onError) {
          log.e(onError);
          _isLoading.value = false;
          update();
        });

    Get.toNamed(Routes.clinicListScreen);
  }

  void clearFilter() {
    isFilteredByService.value = false;
    selectedServiceName = '';
    filteredClinics.clear();
    isVisibility.value = false;
    areaController.clear();
  }
}
