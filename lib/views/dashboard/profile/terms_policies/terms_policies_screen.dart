import '../../../../utils/basic_screen_imports.dart';
import '../../../../widgets/others/gradient_background_widget.dart';

class TermsPoliciesScreen extends StatelessWidget {
  const TermsPoliciesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.blackColor,
      appBar: PrimaryAppBar(
        appBar: AppBar(),
        title: TitleHeading2Widget(
          text: 'Terms & Policies',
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
            'Terms of Service',
            'By using the UniQ application, you agree to comply with and be bound by our terms of service. This includes maintaining the confidentiality of your account and ensuring that all booking information provided is accurate.',
          ),
          verticalSpace(Dimensions.heightSize * 1.5),
          _buildSection(
            'Privacy Policy',
            'Your privacy is important to us. We collect and process your personal data only to facilitate bookings and improve your experience. We do not share your information with third parties without your explicit consent.',
          ),
          verticalSpace(Dimensions.heightSize * 1.5),
          _buildSection(
            'Cancellation Policy',
            'Cancellations made 24 hours prior to the appointment are eligible for a full refund. Late cancellations may incur a fee as determined by the service provider.',
          ),
          verticalSpace(Dimensions.heightSize * 1.5),
          _buildSection(
            'Payment Security',
            'All transactions are processed through secure payment gateways. UniQ does not store your full credit card details on its servers.',
          ),
          verticalSpace(Dimensions.heightSize * 2),
          Center(
            child: TitleHeading5Widget(
              text: 'Last Updated: January 2026',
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
