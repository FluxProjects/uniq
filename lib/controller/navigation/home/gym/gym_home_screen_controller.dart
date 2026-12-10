import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';

import '../../../../backend/local_storage/local_storage.dart';
import '../../../../backend/services/dashboard/gym_api_services.dart';
import '../../../../backend/model/gym/check_gym_schedule_model.dart';
import '../../../../backend/model/gym/schedule_check_book_model.dart';
import '../../../../backend/model/gym/gym_checkout_model.dart';
import '../../../../backend/model/gym/gym_list_model.dart';
import '../../../../backend/model/gym/gym_schedule_service_model.dart';
import '../../../../backend/model/gym/search_gym_model.dart';
import '../../../../backend/model/gym/gym_services_data_model.dart';
import '../../../../backend/services/api_services.dart';
import '../../../../model/schedule_book/schedule_book_model.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/basic_screen_imports.dart';

import '../../../../backend/utils/custom_snackbar.dart';
import '../../../../backend/services/location_service.dart';
import 'package:geolocator/geolocator.dart'; // For Position type

// import '../../../../views/dashboard/home/gym_list_screen.dart';

class GymHomeScreenController extends GetxController {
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

    getGymListProcess()
        .then((value) {
          calculateDistances();
          return getGymScheduleAndServiceProcess();
        })
        .then((v) => getGymServiceData());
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

      if (currentUserPosition != null && _gymListModel != null) {
        for (var gym in _gymListModel!.data.gymList) {
          if (gym.distance != null) continue;

          if (gym.latitude == null || gym.longitude == null) {
            try {
              final location = await locationService.getCoordinatesFromAddress(
                gym.address,
              );
              if (location != null) {
                gym.latitude = location.latitude;
                gym.longitude = location.longitude;
              }
            } catch (e) {
              debugPrint('Error geocoding ${gym.name}: $e');
            }
          }

          if (gym.latitude != null && gym.longitude != null) {
            gym.distance = locationService.calculateDistanceString(
              currentUserPosition!.latitude,
              currentUserPosition!.longitude,
              gym.latitude!,
              gym.longitude!,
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
    FontAwesomeIcons.dumbbell,
    FontAwesomeIcons.personRunning,
    FontAwesomeIcons.bicycle,
    FontAwesomeIcons.personSwimming,
    FontAwesomeIcons.heartPulse,
    FontAwesomeIcons.spa,
    FontAwesomeIcons.spa,
    FontAwesomeIcons.utensils,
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

  final RxList<String> selectedGymOffDays = <String>[].obs;

  void addOffDays(String offDaysRaw) {
    selectedGymOffDays.value = offDaysRaw
        .split(',')
        .map((e) => e.trim())
        .toList();
  }

  ///* Helper to get selected gym safely
  GymItem? get selectedGym {
    var storedId = LocalStorage.getGymId();
    if (_gymListModel == null) return null;

    if (storedId == 0 && gymListModel!.data.gymList.isNotEmpty) {
      return gymListModel!.data.gymList.first;
    }

    if (gymListModel!.data.gymList.isEmpty) return null;

    try {
      return gymListModel!.data.gymList.firstWhere(
        (element) => element.id == storedId,
        orElse: () => gymListModel!.data.gymList.first,
      );
    } catch (e) {
      return null;
    }
  }

  Future<void> selectDate() async {
    if (selectedGym == null) return;

    // Find a valid initial date (not an off day)
    DateTime initial = DateTime.now();
    while (selectedGymOffDays.contains(DateFormat('EEEE').format(initial))) {
      initial = initial.add(Duration(days: 1));
    }

    final DateTime? picked = await showDatePicker(
      context: Get.context!,
      initialDate: initial,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(
        Duration(days: selectedGym!.numberOfDates),
      ),
      selectableDayPredicate: (DateTime date) {
        final formatted = DateFormat('EEEE').format(date); // Monday, etc.
        return !selectedGymOffDays.contains(formatted);
      },
      builder: (context, child) {
        return Theme(
            data: ThemeData.dark().copyWith(
            colorScheme: ColorScheme.dark(
              primary: CustomColor.primaryLightColor,
              onPrimary: CustomColor.whiteColor,
              surface: CustomColor.blackColor,
              onSurface: CustomColor.whiteColor,
            ).copyWith(
              brightness: Brightness.dark,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != selectedDate.value) {
      selectedDate.value = picked;

      checkGymScheduleProcess(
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
    Get.toNamed(Routes.gymScheduleBookScreen);
  }

  ///* api method

  /// >> set loading process & gym Info Model
  final _isLoading = false.obs;
  GymListModel? _gymListModel;

  bool get isLoading => _isLoading.value;

  GymListModel? get gymListModel => _gymListModel;

  ///* Get gym list info api process
  Future<GymListModel?> getGymListProcess() async {
    _isLoading.value = true;
    update();
    await GymApiServices.getGymListApi()
        .then((value) {
          if (value != null) {
            _gymListModel = value;
            _setData(_gymListModel!);
          }
          _isLoading.value = false;
          update();
        })
        .catchError((onError) {
          log.e(onError);
        });
    _isLoading.value = false;
    update();
    return _gymListModel;
  }

  void _setData(GymListModel model) {
    var data = model.data;
    area.clear();
    for (int i = 0; i < data.area.length; i++) {
      area.add(data.area[i].name);
    }
  }

  /// >> set loading process & search model
  final _isUpdateLoading = false.obs;
  bool get isUpdateLoading => _isUpdateLoading.value;
  SearchGymModel? _searchGymModel;

  SearchGymModel? get searchGymModel => _searchGymModel;

  Future<SearchGymModel?> searchGymProcess() async {
    _isUpdateLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {
      "area": index.value,
      "name": areaController.text,
    };

    await GymApiServices.searchGymApi(body: inputBody)
        .then((value) {
          if (value != null) {
            _searchGymModel = value;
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
    return _searchGymModel;
  }

  /// >> set loading process & gym schedule service model
  final _isServiceLoading = false.obs;
  bool get isServiceLoading => _isServiceLoading.value;
  GymScheduleServiceModel? _gymScheduleServiceModel;

  GymScheduleServiceModel? get gymScheduleServiceModel =>
      _gymScheduleServiceModel;

  ///* Get gym schedule info api process
  Future<GymScheduleServiceModel?>
  getGymScheduleAndServiceProcess() async {
    _isServiceLoading.value = true;
    update();
    await GymApiServices.getGymService()
        .then((value) {
          _gymScheduleServiceModel = value!;
          var data = gymScheduleServiceModel!.data.gymHasService;
          var data2 = gymScheduleServiceModel!.data.gymHasSchedule;

          type.clear();
          availableSlot.clear();
          scheduleId.clear();
          maxClientList.clear();
          isAvailableSlotSelected.value = -1;
          selectedIndices.clear();

          // Safety check
          if (selectedGym != null) {
            for (int i = 0; i < data.length; i++) {
              if (data[i].gymListId == selectedGym!.id) {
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
              if (data2[index].gymListId == selectedGym!.id) {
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
    return _gymScheduleServiceModel;
  }

  /// >> set loading process & checkout model
  final _isCheckoutLoading = false.obs;
  GymCheckoutModel? _checkoutModel;

  double price = 0;
  List<String> services = [];

  /// >> get loading process & checkout model
  bool get isCheckoutLoading => _isCheckoutLoading.value;

  GymCheckoutModel? get checkoutModel => _checkoutModel;

  Future<GymCheckoutModel?> checkoutGymProcess() async {
    _isCheckoutLoading.value = true;
    update();

    // Safety check
    if (selectedGym == null) {
      CustomSnackBar.error("Gym information not found");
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
      "gym": selectedGym!.slug,
      "price": price,
      "service": services,
      "date": DateFormat('dd MMMM, yyyy').format(selectedDate.value),
      "schedule": scheduleId[isAvailableSlotSelected.value],
      "message": messageController.text,
    };
    await GymApiServices.gymCheckoutApi(body: inputBody)
        .then((value) {
          _checkoutModel = value;
          if (_checkoutModel != null) {
            Get.toNamed(Routes.gymAppointmentPreviewScreen);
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
  CheckGymScheduleModel? _checkScheduleModel;
  var selectIndex = 100.obs;

  CheckGymScheduleModel? get checkScheduleModel => _checkScheduleModel;

  Future<CheckGymScheduleModel?> checkGymScheduleProcess(
    String date,
  ) async {
    _isScheduleLoading.value = true;
    update();

    Map<String, dynamic> inputBody = {"date": date};

    await GymApiServices.checkGymScheduleApi(body: inputBody)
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

  GymServicesDataModel? _gymServicesDataModel;
  GymServicesDataModel? get gymServicesDataModel =>
      _gymServicesDataModel;

  ///* Get Services data api process
  Future<GymServicesDataModel?> getGymServiceData() async {
    _isServiceDataLoading.value = true;
    update();
    await GymApiServices.getGymServicesDataApi()
        .then((value) {
          if (value != null) {
            _gymServicesDataModel = value;
            var serviceData = _gymServicesDataModel!.data.items;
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
    return _gymServicesDataModel;
  }

  // Filter Logic
  final RxList<GymItem> filteredGyms = <GymItem>[].obs;
  final RxBool isFilteredByService = false.obs;
  String selectedServiceName = '';

  void filterGyms(String serviceName, String categorySlug) async {
    selectedServiceName = serviceName;
    isFilteredByService.value = true;
    filteredGyms.clear();

    _isLoading.value = true;
    update();

    await GymApiServices.getGymListByCategoryApi(categorySlug)
        .then((value) {
          if (value != null) {
            filteredGyms.assignAll(value.data.gymList);
          }
          _isLoading.value = false;
          update();
        })
        .catchError((onError) {
          log.e(onError);
          _isLoading.value = false;
          update();
        });

Get.toNamed(Routes.gymListScreen);
  }

  void clearFilter() {
    isFilteredByService.value = false;
    selectedServiceName = '';
    isVisibility.value = false;
    areaController.clear();
  }
}

