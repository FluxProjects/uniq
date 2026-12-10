import '../../controller/navigation/bottom_navbar_controller.dart';
import '../../controller/pre_home/pre_home_screen_controller.dart';
import '../../routes/routes.dart';
import '../../utils/basic_screen_imports.dart';
import '../../controller/navigation/profile/profile_screen_controller.dart'; // Import ProfileController
import '../../backend/local_storage/local_storage.dart'; // Import LocalStorage
import 'package:url_launcher/url_launcher.dart'; // Import url_launcher
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../controller/booking_notification/booking_controller.dart';
import '../../controller/navigation/profile/help_support_controller.dart';

class PreHomeScreenMobile extends StatelessWidget {
  PreHomeScreenMobile({super.key});

  final controller = Get.put(PreHomeScreenController());
  final bottomNavBarController = Get.put(BottomNavBarController());
  final profileController = Get.isRegistered<ProfileScreenController>()
      ? Get.find<ProfileScreenController>()
      : Get.put(ProfileScreenController(), permanent: true);
  final bookingController = Get.put(BookingController(), permanent: true);

  // Star field data
  final List<Map<String, double>> starPositions = List.generate(
    30,
    (index) => {
      'x': (index * 37) % 100 / 100.0,
      'y': (index * 73) % 100 / 100.0,
    },
  );
  final List<double> starSizes = List.generate(
    30,
    (index) => 1.0 + (index % 3) * 0.5,
  );

  final List<PreHomeCard> salonCards = [
    PreHomeCard(
      icon: Icons.grid_view_outlined,
      label: 'Services',
      route: 'home',
    ),
    PreHomeCard(
      icon: Icons.content_cut_outlined,
      label: 'Salons',
      route: Routes.parlourListScreen,
    ),
    PreHomeCard(
      icon: Icons.event_available_outlined,
      label: 'Bookings',
      route: 'appointments',
    ),
    PreHomeCard(icon: Icons.person_outline, label: 'Profile', route: 'profile'),
  ];

final List<PreHomeCard> clinicCards = [
    PreHomeCard(
      icon: Icons.grid_view_outlined,
      label: 'Services',
      route: 'clinic_home',
    ),
    PreHomeCard(
      icon: Icons.local_hospital_outlined,
      label: 'Clinics',
      route: Routes.clinicListScreen,
    ),
    PreHomeCard(
      icon: Icons.event_available_outlined,
      label: 'Bookings',
      route: 'appointments',
    ),
    PreHomeCard(icon: Icons.person_outline, label: 'Profile', route: 'profile'),
  ];

  final List<PreHomeCard> lifestyleCards = [
    PreHomeCard(
      icon: Icons.fitness_center,
      label: 'Gym',
      route: Routes.gymHomeScreen,
    ),
    PreHomeCard(
      icon: Icons.sports_tennis,
      label: 'Paddle',
      route: Routes.paddleHomeScreen,
    ),
    PreHomeCard(
      icon: Icons.event_available_outlined,
      label: 'Bookings',
      route: 'appointments',
    ),
    PreHomeCard(icon: Icons.person_outline, label: 'Profile', route: 'profile'),
  ];

  final List<PreHomeCard> aiBeautyCards = [
    PreHomeCard(
      icon: Icons.eco,
      label: 'Skincare',
      route: Routes.skincareRoutineScreen,
    ),
    PreHomeCard(
      icon: Icons.search,
      label: 'Analyzer',
      route: Routes.skinAnalyzerScreen,
    ),
    PreHomeCard(
      icon: Icons.style,
      label: 'Style',
      route: Routes.styleRecommenderScreen,
    ),
    PreHomeCard(
      icon: Icons.science_outlined,
      label: 'Ingredients',
      route: Routes.ingredientCheckerScreen,
    ),
    PreHomeCard(
      icon: Icons.smart_toy,
      label: 'Coach',
      route: Routes.beautyCoachScreen,
    ),
    PreHomeCard(
      icon: Icons.wb_sunny,
      label: 'Climate',
      route: Routes.climateShieldAdvisorScreen,
    ),
    PreHomeCard(
      icon: Icons.air,
      label: 'Pollution',
      route: Routes.pollutionGuardAdvisorScreen,
    ),
    PreHomeCard(
      icon: Icons.brush_outlined,
      label: 'Nail Art',
      route: Routes.nailArtGeneratorScreen,
    ),
    PreHomeCard(
      icon: Icons.face_retouching_natural,
      label: 'Makeup',
      route: Routes.makeupLookGeneratorScreen,
    ),
  ];

  final List<PreHomeCard> supportCards = [
    PreHomeCard(icon: Icons.quiz_outlined, label: 'FAQs', route: 'faq'),
    PreHomeCard(
      icon: Icons.history_edu_outlined,
      label: 'Terms & Policies',
      route: 'terms',
    ),
    PreHomeCard(icon: Icons.info_outline, label: 'About Us', route: 'about'),
    PreHomeCard(
      icon: Icons.contact_support_outlined,
      label: 'Contact Us',
      route: 'contact',
    ),
  ];

  List<PreHomeCard> get currentCards {
    switch (controller.selectedCategory.value) {
      case 'CLINIC':
        return clinicCards;
      case 'LIFESTYLE':
        return lifestyleCards;
      case 'AI BEAUTY':
        return aiBeautyCards;
      case 'SUPPORT':
        return supportCards;
      case 'SALON':
      default:
        return salonCards;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.blackColor,
      extendBody: true,
      bottomNavigationBar: _buildBottomNavigation(context),
      body: SafeArea(
        child: Stack(
          children: [
            _buildStarfield(context),
            Column(
              children: [
                _buildTopNavigation(context),
                _buildAdBanner(context),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        _buildTitleSection(context),
                        _buildMainContent(context),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopNavigation(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: CustomColor.primaryLightColor.withOpacity(0.3),
            width: 1,
          ),
        ),
      ),
      child: Obx(
        () => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildNavTab('SALON', controller.selectedCategory.value == 'SALON'),
              _buildNavTab(
                'CLINIC',
                controller.selectedCategory.value == 'CLINIC',
              ),
              _buildNavTab(
                'LIFESTYLE',
                controller.selectedCategory.value == 'LIFESTYLE',
              ),
              _buildNavTab(
                'AI BEAUTY',
                controller.selectedCategory.value == 'AI BEAUTY',
              ),
              _buildNavTab(
                'SUPPORT',
                controller.selectedCategory.value == 'SUPPORT',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavTab(String title, bool isActive) {
    return InkWell(
      onTap: () => controller.updateCategory(title),
      child: Container(
        padding: EdgeInsets.symmetric(
            vertical: Dimensions.paddingSize * 0.5,
            horizontal: Dimensions.paddingSize * 0.8),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isActive
                  ? CustomColor.primaryLightColor
                  : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: TitleHeading4Widget(
          text: title,
          textAlign: TextAlign.center,
          color: isActive
              ? CustomColor.primaryLightColor
              : CustomColor.whiteColor.withOpacity(0.6),
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          fontSize: Dimensions.headingTextSize3,
        ),
      ),
    );
  }

  Widget _buildAdBanner(BuildContext context) {
    return Obx(() {
      String? bannerImage;
      if (controller.selectedCategory.value == 'SALON') {
        bannerImage = 'assets/banners/salon_offer_banner_1769065702286.png';
      } else if (controller.selectedCategory.value == 'CLINIC') {
        bannerImage = 'assets/banners/clinic_offer_banner_1769065730644.png';
      } else if (controller.selectedCategory.value == 'AI BEAUTY') {
        bannerImage = 'assets/banners/ai_beauty_banner_1769066924796.png';
      }

      if (bannerImage == null) return const SizedBox.shrink();

      return Container(
        margin: EdgeInsets.symmetric(
          horizontal: Dimensions.paddingSize * 0.8,
          vertical: Dimensions.paddingSize * 0.5,
        ),
        height: MediaQuery.of(context).size.height * 0.18,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Dimensions.radius),
          image: DecorationImage(
            image: AssetImage(bannerImage),
            fit: BoxFit.cover,
          ),
          border: Border.all(
            color: CustomColor.primaryLightColor.withOpacity(0.3),
            width: 1,
          ),
        ),
      );
    });
  }

  Widget _buildTitleSection(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Dimensions.paddingSize,
        vertical: Dimensions.paddingSize * 1.0,
      ),
      child: Column(
        children: [
          verticalSpace(Dimensions.heightSize * 0.2),
          TitleHeading1Widget(
            text: 'Welcome to UniQ',
            color: CustomColor.primaryLightColor,
            fontWeight: FontWeight.bold,
            fontSize: Dimensions.headingTextSize1 * 1.2,
          ),
          verticalSpace(Dimensions.heightSize * 0.5),
          Obx(
            () => TitleHeading3Widget(
              text: profileController.isLoading
                  ? 'Loading...'
                  : '${profileController.profileInfoModel.data.userInfo.firstname} ${profileController.profileInfoModel.data.userInfo.lastname}',
              color: CustomColor.whiteColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          verticalSpace(Dimensions.heightSize * 0.2),
          TitleHeading5Widget(
            text: LocalStorage.getUserRoleLabel(),
            color: CustomColor.primaryLightColor,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Dimensions.paddingSize * 0.8,
        vertical: Dimensions.paddingSize * 0.5,
      ),
      child: Obx(
        () => GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: controller.selectedCategory.value == 'AI BEAUTY'
                ? 3
                : 4,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: controller.selectedCategory.value == 'AI BEAUTY'
                ? 1.1
                : 0.88,
          ),
          itemCount: currentCards.length,
          itemBuilder: (context, index) =>
              _buildCard(context, currentCards[index]),
        ),
      ),
    );
  }

  Widget _buildCard(BuildContext context, PreHomeCard card) {
    return InkWell(
      onTap: () => _handleCardTap(card),
      borderRadius: BorderRadius.circular(Dimensions.radius * 0.8),
      child: Container(
        padding: EdgeInsets.all(Dimensions.paddingSize * 0.15),
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border.all(
            color: CustomColor.primaryLightColor.withOpacity(0.6),
            width: 1.0,
          ),
          borderRadius: BorderRadius.circular(Dimensions.radius * 0.6),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              card.icon,
              size: Dimensions.iconSizeLarge * 0.9,
              color: CustomColor.primaryLightColor,
            ),
            verticalSpace(Dimensions.heightSize * 0.2),
            Flexible(
              child: TitleHeading5Widget(
                text: card.label,
                color: CustomColor.primaryLightColor,
                fontSize: Dimensions.headingTextSize5,
                fontWeight: FontWeight.w500,
                textAlign: TextAlign.center,
                maxLines: 2,
                textOverflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavigation(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Dimensions.paddingSize * 1.5,
        vertical: Dimensions.paddingSize * 0.5,
      ),
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border(
          top: BorderSide(
            color: CustomColor.primaryLightColor.withOpacity(0.3),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildBottomNavIcon(
              Icons.call_outlined,
              false,
              onTap: () async {
                final Uri launchUri = Uri.parse('tel:+97444123456');
                if (!await launchUrl(launchUri)) {
                  debugPrint('Could not launch $launchUri');
                }
              },
            ),
            _buildBottomNavIcon(
              FontAwesomeIcons.whatsapp,
              false,
              onTap: () async {
                final Uri launchUri = Uri.parse('https://wa.me/97444123456');
                if (!await launchUrl(launchUri)) {
                  debugPrint('Could not launch $launchUri');
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavIcon(
    Object icon,
    bool isActive, {
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(Dimensions.paddingSize * 0.4),
        child: icon is IconData
            ? Icon(
                icon,
                size: Dimensions.iconSizeLarge * 0.9,
                color: CustomColor.primaryLightColor,
              )
            : FaIcon(
                icon as FaIconData,
                size: Dimensions.iconSizeLarge * 0.9,
                color: CustomColor.primaryLightColor,
              ),
      ),
    );
  }

  void _handleCardTap(PreHomeCard card) {
    if (card.route == 'soon') {
      Get.snackbar(
        'Feature Coming Soon',
        'This feature is currently under development.',
      );
      return;
    }
    if (card.route == 'home') {
      bottomNavBarController.activeModule.value = 'SALON';
      bottomNavBarController.selectedIndex.value = 4;
      Get.offAllNamed(Routes.bottomNavigationBar, arguments: 4);
    } else if (card.route == Routes.parlourListScreen) {
      bottomNavBarController.activeModule.value = 'SALON';
      controller.navigateToCard(card.route);
    } else if (card.route == 'clinic_home') {
      bottomNavBarController.activeModule.value = 'CLINIC';
      Get.toNamed(Routes.clinicHomeScreen);
    } else if (card.route == Routes.clinicListScreen) {
      bottomNavBarController.activeModule.value = 'CLINIC';
      controller.navigateToCard(card.route);
    } else if (card.route == Routes.gymHomeScreen) {
      bottomNavBarController.activeModule.value = 'GYM';
      controller.navigateToCard(card.route);
    } else if (card.route == Routes.paddleHomeScreen) {
      bottomNavBarController.activeModule.value = 'PADDLE';
      controller.navigateToCard(card.route);
    } else if (card.route == 'profile') {
      bottomNavBarController.selectedIndex.value = 3;
      Get.offAllNamed(Routes.bottomNavigationBar, arguments: 3);
    } else if (card.route == 'appointments') {
      if (controller.selectedCategory.value == 'CLINIC') {
        bookingController.selectedTabIndex.value = 1;
      } else if (controller.selectedCategory.value == 'LIFESTYLE') {
        bookingController.selectedTabIndex.value = 2;
      } else {
        bookingController.selectedTabIndex.value = 0;
      }
      bottomNavBarController.selectedIndex.value = 2;
      Get.offAllNamed(Routes.bottomNavigationBar, arguments: 2);
    } else if (card.route == 'about') {
      Get.toNamed(Routes.aboutUsScreen);
    } else if (card.route == 'terms') {
      Get.toNamed(Routes.termsPoliciesScreen);
    } else if (card.route == 'faq') {
      Get.toNamed(Routes.helpSupportScreen);
      Future.delayed(const Duration(milliseconds: 100), () {
        if (Get.isRegistered<HelpSupportController>()) {
          Get.find<HelpSupportController>().activeTab.value = 'faq';
        }
      });
    } else if (card.route == 'contact') {
      Get.toNamed(Routes.helpSupportScreen);
      Future.delayed(const Duration(milliseconds: 100), () {
        if (Get.isRegistered<HelpSupportController>()) {
          Get.find<HelpSupportController>().activeTab.value = 'contact';
        }
      });
    } else {
      controller.navigateToCard(card.route);
    }
  }

  Widget _buildStarfield(BuildContext context) {
    final Size screenSize = MediaQuery.sizeOf(context);
    return Stack(
      children: List.generate(
        30,
        (index) => Positioned(
          left: starPositions[index]['x']! * screenSize.width,
          top: starPositions[index]['y']! * screenSize.height,
          child: AnimatedOpacity(
            opacity: 0.7,
            duration: Duration(milliseconds: 800 + (index * 100)),
            child: Container(
              width: starSizes[index],
              height: starSizes[index],
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: CustomColor.primaryLightColor.withOpacity(0.7),
                boxShadow: [
                  BoxShadow(
                    color: CustomColor.primaryLightColor.withOpacity(0.4),
                    blurRadius: 4,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class PreHomeCard {
  final IconData icon;
  final String label;
  final String route;

  PreHomeCard({required this.icon, required this.label, required this.route});
}
