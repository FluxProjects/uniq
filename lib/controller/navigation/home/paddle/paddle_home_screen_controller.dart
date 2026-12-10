import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';

import '../../../../backend/local_storage/local_storage.dart';
import '../../../../backend/services/dashboard/paddle_api_services.dart';
import '../../../../backend/model/paddle/check_paddle_schedule_model.dart';
import '../../../../backend/model/paddle/schedule_check_book_model.dart';
import '../../../../backend/model/paddle/paddle_checkout_model.dart';
import '../../../../backend/model/paddle/paddle_list_model.dart';
import '../../../../backend/model/paddle/paddle_schedule_service_model.dart';
import '../../../../backend/model/paddle/search_paddle_model.dart';
import '../../../../backend/model/paddle/paddle_services_data_model.dart';
import '../../../../backend/services/api_services.dart';
import '../../../../model/schedule_book/schedule_book_model.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/basic_screen_imports.dart';

import '../../../../backend/utils/custom_snackbar.dart';
import '../../../../backend/services/location_service.dart';
import 'package:geolocator/geolocator.dart'; // For Position type

import 'package:get/get.dart';

class PaddleHomeScreenController extends GetxController {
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
    // Initialize service if not already put
    if (!Get.isRegistered<LocationService>()) {
      Get.put(LocationService());
    }

    getPaddleListProcess()
        .then((value) {
          calculateDistances();
          return getPaddleScheduleAndServiceProcess();
        })
        .then((v) => getPaddleServiceData());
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

      if (currentUserPosition != null && _paddleListModel != null) {
        for (var paddle in _paddleListModel!.data.paddleList) {
          if (paddle.distance != null) continue;

          if (paddle.latitude == null || paddle.longitude == null) {
            try {
              final location = await locationService.getCoordinatesFromAddress(
                paddle.address,
              );
              if (location != null) {
                paddle.latitude = location.latitude;
                paddle.longitude = location.longitude;
              }
            } catch (e) {
              debugPrint('Error geocoding ${paddle.name}: $e');
            }
          }

          if (paddle.latitude != null && paddle.longitude != null) {
            paddle.distance = locationService.calculateDistanceString(
              currentUserPosition!.latitude,
              currentUserPosition!.longitude,
              paddle.latitude!,
              paddle.longitude!,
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
    FontAwesomeIcons.circle,
    FontAwesomeIcons.circle,
    FontAwesomeIcons.volleyball,
    FontAwesomeIcons.basketball,
    FontAwesomeIcons.football,
    FontAwesomeIcons.circle,
    FontAwesomeIcons.heartPulse,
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

  final RxList<String> selectedPaddleOffDays = <String>[].obs;

  void addOffDays(String offDaysRaw) {
    selectedPaddleOffDays.value = offDaysRaw
        .split(',')
        .map((e) => e.trim())
        .toList();
  }

  ///* Helper to get selected paddle safely
  PaddleList? get selectedPaddle {
    var storedId = LocalStorage.getPaddleId();
    if (_paddleListModel == null) return null;

    if (storedId == 0 && paddleListModel!.data.paddleList.isNotEmpty) {
      return paddleListModel!.data.paddleList.first;
    }

    if (paddleListModel!.data.paddleList.isEmpty) return null;

    try {
      return paddleListModel!.data.paddleList.firstWhere(
        (element) => element.id == storedId,
        orElse: () => paddleListModel!.data.paddleList.first,
      );
    } catch (e) {
      return null;
    }
  }

  Future<void> selectDate() async {
    if (selectedPaddle == null) return;

    // Find a valid initial date (not an off day)
    DateTime initial = DateTime.now();
    while (selectedPaddleOffDays.contains(DateFormat('EEEE').format(initial))) {
      initial = initial.add(Duration(days: 1));
    }

    final DateTime? picked = await showDatePicker(
      context: Get.context!,
      initialDate: initial,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(
        Duration(days: selectedPaddle!.numberOfDates),
      ),
      selectableDayPredicate: (DateTime date) {
        final formatted = DateFormat('EEEE').format(date);
        return !selectedPaddleOffDays.contains(formatted);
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
            // dialogBackgroundColor: CustomColor.blackColor,  // deprecated
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != selectedDate.value) {
      selectedDate.value = picked;

      checkPaddleScheduleProcess(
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
    Get.toNamed(Routes.paddleScheduleBookScreen);
  }

  ///* api method

  /// >> set loading process & paddle Info Model
  final _isLoading = false.obs;
  PaddleListModel? _paddleListModel;

  bool get isLoading => _isLoading.value;

  PaddleListModel? get paddleListModel => _paddleListModel;

  ///* Get paddle list info api process
  Future<PaddleListModel?> getPaddleListProcess() async {
    _isLoading.value = true;
    update();
    await PaddleApiServices.getPaddleListApi()
        .then((value) {
          if (value != null) {
            _paddleListModel = value;
            _setData(_paddleListModel!);
          }
          _isLoading.value = false;
          update();
        })
        .catchError((onError) {
          log.e(onError);
        });
    _isLoading.value = false;
    update();
    return _paddleListModel;
  }

  void _setData(PaddleListModel model) {
    var data = model.data;
    area.clear();
    for (int i = 0; i < data.area.length; i++) {
      area.add(data.area[i].name);
    }
  }

  /// >> set loading process & search model
  final _isUpdateLoading = false.obs;
  bool get isUpdateLoading => _isUpdateLoading.value;
  SearchPaddleModel? _searchPaddleModel;

  SearchPaddleModel? get searchPaddleModel => _searchPaddleModel;

  Future<SearchPaddleModel?> searchPaddleProcess() async {
    _isUpdateLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {
      "area": index.value,
      "name": areaController.text,
    };

    await PaddleApiServices.searchPaddleApi(body: inputBody)
        .then((value) {
          if (value != null) {
            _searchPaddleModel = value;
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
    return _searchPaddleModel;
  }

  /// >> set loading process & paddle schedule service model
  final _isServiceLoading = false.obs;
  bool get isServiceLoading => _isServiceLoading.value;
  PaddleScheduleServiceModel? _paddleScheduleServiceModel;

  PaddleScheduleServiceModel? get paddleScheduleServiceModel =>
      _paddleScheduleServiceModel;

  ///* Get paddle schedule info api process
  Future<PaddleScheduleServiceModel?>
  getPaddleScheduleAndServiceProcess() async {
    _isServiceLoading.value = true;
    update();
    await PaddleApiServices.getPaddleService()
        .then((value) {
          _paddleScheduleServiceModel = value!;
          var data = paddleScheduleServiceModel!.data.paddleHasService;
          var data2 = paddleScheduleServiceModel!.data.paddleHasSchedule;

          type.clear();
          availableSlot.clear();
          scheduleId.clear();
          maxClientList.clear();
          isAvailableSlotSelected.value = -1;
          selectedIndices.clear();

          // Safety check
          if (selectedPaddle != null) {
            for (int i = 0; i < data.length; i++) {
              if (data[i].paddleListId == selectedPaddle!.id) {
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
              if (data2[index].paddleListId == selectedPaddle!.id) {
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
    return _paddleScheduleServiceModel;
  }

  /// >> set loading process & checkout model
  final _isCheckoutLoading = false.obs;
  PaddleCheckoutModel? _checkoutModel;

  double price = 0;
  List<String> services = [];

  /// >> get loading process & checkout model
  bool get isCheckoutLoading => _isCheckoutLoading.value;

  PaddleCheckoutModel? get checkoutModel => _checkoutModel;

  Future<PaddleCheckoutModel?> checkoutPaddleProcess() async {
    _isCheckoutLoading.value = true;
    update();

    // Safety check
    if (selectedPaddle == null) {
      CustomSnackBar.error("Paddle information not found");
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
      "paddle": selectedPaddle!.slug,
      "price": price,
      "service": services,
      "date": DateFormat('dd MMMM, yyyy').format(selectedDate.value),
      "schedule": scheduleId[isAvailableSlotSelected.value],
      "message": messageController.text,
    };
    await PaddleApiServices.paddleCheckoutApi(body: inputBody)
        .then((value) {
          _checkoutModel = value;
          if (_checkoutModel != null) {
            Get.toNamed(Routes.paddleAppointmentPreviewScreen);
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

  //for toggle in type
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
  CheckPaddleScheduleModel? _checkScheduleModel;
  var selectIndex = 100.obs;

  CheckPaddleScheduleModel? get checkScheduleModel => _checkScheduleModel;

  Future<CheckPaddleScheduleModel?> checkPaddleScheduleProcess(
    String date,
  ) async {
    _isScheduleLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {"date": date};

    await PaddleApiServices.checkPaddleScheduleApi(body: inputBody)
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

  PaddleServicesDataModel? _paddleServicesDataModel;
  PaddleServicesDataModel? get paddleServicesDataModel =>
      _paddleServicesDataModel;

  ///* Get Services data api process
  Future<PaddleServicesDataModel?> getPaddleServiceData() async {
    _isServiceDataLoading.value = true;
    update();
    await PaddleApiServices.getPaddleServicesDataApi()
        .then((value) {
          if (value != null) {
            _paddleServicesDataModel = value;
            var serviceData = _paddleServicesDataModel!.data.items;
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
    return _paddleServicesDataModel;
  }

  // Filter Logic
  final RxList<PaddleList> filteredPaddles = <PaddleList>[].obs;
  final RxBool isFilteredByService = false.obs;
  String selectedServiceName = '';

  void filterPaddles(String serviceName, String categorySlug) async {
    selectedServiceName = serviceName;
    isFilteredByService.value = true;
    filteredPaddles.clear();

    _isLoading.value = true;
    update();

    await PaddleApiServices.getPaddleListByCategoryApi(categorySlug)
        .then((value) {
          if (value != null) {
            filteredPaddles.assignAll(value.data.paddleList);
          }
          _isLoading.value = false;
          update();
        })
        .catchError((onError) {
          log.e(onError);
          _isLoading.value = false;
          update();
        });

    Get.toNamed(Routes.paddleListScreen);
  }

  void clearFilter() {
    isFilteredByService.value = false;
    selectedServiceName = '';
    isVisibility.value = false;
    areaController.clear();
  }
}
