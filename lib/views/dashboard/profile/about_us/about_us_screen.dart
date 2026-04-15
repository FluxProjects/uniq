import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/others/gradient_background_widget.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.blackColor,
      appBar: PrimaryAppBar(
        appBar: AppBar(),
        title: TitleHeading2Widget(
          text: 'About Us',
          fontWeight: FontWeight.bold,
          color: CustomColor.primaryLightColor,
        ),
        backgroundColor: CustomColor.transparentColor,
        elevation: 0,
        autoLeading: true,
        appbarColor: CustomColor.transparentColor,
      ),
      body: _bodyWidget(context),
    );
  }

  Widget _bodyWidget(BuildContext context) {
    return GradientBackgroundWidget(
      child: ListView(
        padding: EdgeInsets.all(Dimensions.paddingSize),
        children: [
          _buildSection(
            'Our Mission',
            'To provide a seamless and premium experience for salon and clinic bookings, bringing professional beauty and health services to your fingertips.',
          ),
          verticalSpace(Dimensions.heightSize * 1.5),
          _buildSection(
            'Who We Are',
            'UniQ is Qatar\'s premier platform for beauty and wellness. We connect users with top-rated salons and medical clinics, ensuring quality, reliability, and convenience in every booking.',
          ),
          verticalSpace(Dimensions.heightSize * 1.5),
          _buildSection(
            'Why Choose Us?',
            '• Verified Professional Services\n• Easy Online Booking & Payments\n• Specialized AI Beauty Tools\n• Reward Programs for Members',
          ),
          verticalSpace(Dimensions.heightSize * 2),
          Center(
            child: TitleHeading5Widget(
              text: 'Version 1.0.0',
              color: CustomColor.whiteColor.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TitleHeading3Widget(
          text: title,
          fontWeight: FontWeight.bold,
          color: CustomColor.primaryLightColor,
        ),
        verticalSpace(Dimensions.heightSize * 0.5),
        TitleHeading4Widget(
          text: content,
          color: CustomColor.whiteColor.withOpacity(0.8),
        ),
      ],
    );
  }
}
