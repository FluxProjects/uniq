import '../../utils/basic_screen_imports.dart';
import '../../backend/utils/custom_loading_api.dart';
import '../../controller/basic_settings/basic_settings_controller.dart';
import '../../controller/profile/splash_screen_controller.dart';

class SplashScreenMobile extends StatelessWidget {
  SplashScreenMobile({super.key});

  final appSettingController = Get.put(BasicSettingsController());
  final splashController = Get.put(SplashScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.blackColor,
      body: Obx(
        () => appSettingController.isLoading
            ? const CustomLoadingAPI()
            : _buildAnimatedSplash(context),
      ),
    );
  }

  Widget _buildAnimatedSplash(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height,
      width: MediaQuery.sizeOf(context).width,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFF111111),
            CustomColor.blackColor,
            CustomColor.blackColor,
          ],
          begin: Alignment.center,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          // Starfield background
          _buildStarfield(),

          // Main content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Animated logo
                Obx(
                  () => AnimatedOpacity(
                    opacity: splashController.logoOpacity.value,
                    duration: const Duration(milliseconds: 800),
                    child: AnimatedScale(
                      scale: splashController.logoScale.value,
                      duration: const Duration(milliseconds: 800),
                      curve: Curves.elasticOut,
                      child: _buildLogo(context),
                    ),
                  ),
                ),

                SizedBox(height: 30.h),

                // Brand name
                Obx(
                  () => AnimatedOpacity(
                    opacity: splashController.textOpacity.value,
                    duration: const Duration(milliseconds: 800),
                    child: Text(
                      'UniQ',
                      style: TextStyle(
                        fontSize: 28.sp,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 4,
                        color: CustomColor.primaryLightColor,
                        shadows: [
                          Shadow(
                            color: CustomColor.primaryLightColor.withOpacity(
                              0.4,
                            ),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 15.h),

                // Animated line
                Obx(
                  () => AnimatedContainer(
                    duration: const Duration(milliseconds: 800),
                    width:
                        splashController.lineWidth.value *
                        MediaQuery.of(context).size.width *
                        0.6,
                    height: 2.h,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          CustomColor.primaryLightColor.withOpacity(0.2),
                          CustomColor.primaryLightColor,
                          CustomColor.primaryLightColor.withOpacity(0.2),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 15.h),

                // Tagline
                Obx(
                  () => AnimatedOpacity(
                    opacity: splashController.taglineOpacity.value,
                    duration: const Duration(milliseconds: 800),
                    child: Text(
                      'EXCEPTIONAL EXPERIENCES',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 2,
                        color: CustomColor.cardLightTextColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogo(BuildContext context) {
    return Obx(
      () => Container(
        width: 150.w,
        height: 150.h,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [
              const Color(0xFFD4AF37),
              const Color(0xFFFFD700),
              const Color(0xFFFFDF00),
              const Color(0xFFDAA520),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: CustomColor.primaryLightColor.withOpacity(
                0.6 + (splashController.glowIntensity.value * 0.4),
              ),
              blurRadius: 20 + (splashController.glowIntensity.value * 30),
              spreadRadius: 2 + (splashController.glowIntensity.value * 8),
            ),
            BoxShadow(
              color: CustomColor.primaryLightColor.withOpacity(
                0.3 + (splashController.glowIntensity.value * 0.3),
              ),
              blurRadius: 40 + (splashController.glowIntensity.value * 40),
              spreadRadius: 5 + (splashController.glowIntensity.value * 15),
            ),
          ],
        ),
        child: Center(
          child: Text(
            'Q',
            style: TextStyle(
              fontSize: 80.sp,
              fontWeight: FontWeight.bold,
              color: CustomColor.blackColor,
              shadows: [
                Shadow(
                  color: Colors.black.withOpacity(0.5),
                  offset: const Offset(3, 3),
                  blurRadius: 6,
                ),
                Shadow(
                  color: Colors.black.withOpacity(0.3),
                  offset: const Offset(-1, -1),
                  blurRadius: 2,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStarfield() {
    return Stack(
      children: List.generate(
        50,
        (index) => Positioned(
          left:
              (splashController.starPositions[index]['x'] ?? 0.0) *
              MediaQuery.of(Get.context!).size.width,
          top:
              (splashController.starPositions[index]['y'] ?? 0.0) *
              MediaQuery.of(Get.context!).size.height,
          child: Obx(
            () => AnimatedOpacity(
              opacity: splashController.starOpacities[index].value,
              duration: Duration(milliseconds: 1000 + (index * 50)),
              child: Container(
                width: splashController.starSizes[index],
                height: splashController.starSizes[index],
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: CustomColor.primaryLightColor.withOpacity(0.6),
                  boxShadow: [
                    BoxShadow(
                      color: CustomColor.primaryLightColor.withOpacity(0.3),
                      blurRadius: 4,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
