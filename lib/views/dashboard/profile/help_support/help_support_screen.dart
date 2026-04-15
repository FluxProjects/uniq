import '../../../../controller/navigation/profile/help_support_controller.dart';
import '../../../../utils/basic_screen_imports.dart';

class HelpSupportScreen extends StatelessWidget {
  final controller = Get.put(HelpSupportController());

  HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColor.blackColor,
      appBar: PrimaryAppBar(
        appBar: AppBar(),
        title: TitleHeading2Widget(
          text: 'Help & Support',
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
    return Container(
      color: CustomColor.blackColor,
      child: Column(
        children: [
          _tabContainer(context),
          Expanded(
            child: Obx(() {
              switch (controller.activeTab.value) {
                case 'faq':
                  return _faqTab(context);
                case 'contact':
                  return _contactTab(context);
                case 'message':
                  return _messageTab(context);
                default:
                  return _faqTab(context);
              }
            }),
          ),
        ],
      ),
    );
  }

  Widget _tabContainer(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: CustomColor.primaryLightColor.withOpacity(0.3),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          _tabItem('FAQ', 'faq'),
          _tabItem('Contact Us', 'contact'),
          _tabItem('Send Message', 'message'),
        ],
      ),
    );
  }

  Widget _tabItem(String title, String tab) {
    return Expanded(
      child: Obx(() {
        bool isActive = controller.activeTab.value == tab;
        return InkWell(
          onTap: () => controller.changeTab(tab),
          child: Container(
            padding: EdgeInsets.symmetric(
              vertical: Dimensions.paddingSize * 0.5,
            ),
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
            child: Center(
              child: Text(
                title,
                style: CustomStyle.darkHeading4TextStyle.copyWith(
                  color: isActive
                      ? CustomColor.primaryLightColor
                      : CustomColor.whiteColor.withOpacity(0.6),
                  fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                  fontSize: Dimensions.headingTextSize3,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _faqTab(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(Dimensions.paddingSize * 0.7),
      physics: const BouncingScrollPhysics(),
      children: [
        _renderFAQItem(
          'How do I book a salon appointment?',
          'You can book a salon appointment by navigating to the Salon Bookings section from the home screen, selecting your preferred salon, choosing a stylist, and picking an available time slot.',
        ),
        _renderFAQItem(
          'Can I cancel my booking?',
          'Yes, you can cancel your booking up to 24 hours before the scheduled time without any cancellation fee. To cancel, go to My Bookings and select the booking you wish to cancel.',
        ),
        _renderFAQItem(
          'How do I change my payment method?',
          'You can manage your payment methods by going to the Payment Methods section in your profile. There you can add, remove, or update your payment information.',
        ),
        _renderFAQItem(
          'What is the membership program?',
          'Our membership program offers exclusive benefits including priority bookings, special discounts, and access to member-only events. You can learn more about membership options by contacting our customer service.',
        ),
        _renderFAQItem(
          'How do I book a padel court?',
          'To book a padel court, navigate to the Padel Bookings section from the home screen, select your preferred location, and choose an available time slot.',
        ),
        _renderFAQItem(
          'What are the operating hours?',
          'Our facilities are generally open from 8:00 AM to 10:00 PM daily. Specific operating hours for each service can be found on their respective booking pages.',
        ),
      ],
    );
  }

  Widget _renderFAQItem(String question, String answer) {
    return Container(
      margin: EdgeInsets.only(bottom: Dimensions.heightSize),
      padding: EdgeInsets.all(Dimensions.paddingSize * 0.7),
      decoration: BoxDecoration(
        color: CustomColor.whiteColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(Dimensions.radius),
        border: Border.all(
          color: CustomColor.primaryLightColor.withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.help_outline,
                color: CustomColor.primaryLightColor,
                size: 20,
              ),
              horizontalSpace(Dimensions.widthSize),
              Expanded(
                child: TitleHeading4Widget(
                  text: question,
                  fontWeight: FontWeight.bold,
                  color: CustomColor.primaryLightColor,
                ),
              ),
            ],
          ),
          verticalSpace(Dimensions.heightSize * 0.5),
          Padding(
            padding: EdgeInsets.only(left: 28),
            child: TitleHeading5Widget(
              text: answer,
              color: CustomColor.whiteColor.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _contactTab(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(Dimensions.paddingSize * 0.7),
      physics: const BouncingScrollPhysics(),
      children: [
        _contactCard(
          icon: Icons.phone_outlined,
          title: 'Phone Support',
          detail: '+974 4412 3456',
          hours: 'Available 9:00 AM - 6:00 PM',
          buttonText: 'Call',
          onTap: () => controller.handleCall(),
        ),
        _contactCard(
          icon: Icons.email_outlined,
          title: 'Email Support',
          detail: 'support@qclub.qa',
          hours: '24/7 Support',
          buttonText: 'Email',
          onTap: () => controller.handleEmail(),
        ),
        _contactCard(
          icon: Icons.chat_outlined,
          title: 'WhatsApp',
          detail: '+974 4412 3456',
          hours: 'Available 24/7',
          buttonText: 'Chat',
          onTap: () => controller.handleWhatsapp(),
        ),
        _contactCard(
          icon: Icons.location_on_outlined,
          title: 'Visit Us',
          detail: 'Q Club, West Bay',
          hours: 'Doha, Qatar',
          buttonText: 'Map',
          onTap: () {
            // Placeholder for map functionality
          },
        ),
      ],
    );
  }

  Widget _contactCard({
    required IconData icon,
    required String title,
    required String detail,
    required String hours,
    required String buttonText,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: Dimensions.heightSize),
      padding: EdgeInsets.all(Dimensions.paddingSize * 0.7),
      decoration: BoxDecoration(
        color: CustomColor.whiteColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(Dimensions.radius),
        border: Border.all(
          color: CustomColor.primaryLightColor.withOpacity(0.3),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: CustomColor.primaryLightColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: CustomColor.primaryLightColor, size: 24),
          ),
          horizontalSpace(Dimensions.widthSize),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TitleHeading4Widget(
                  text: title,
                  fontWeight: FontWeight.bold,
                  color: CustomColor.primaryLightColor,
                ),
                TitleHeading5Widget(text: detail),
                TitleHeading5Widget(
                  text: hours,
                  color: CustomColor.whiteColor.withOpacity(0.5),
                  fontSize: Dimensions.headingTextSize6,
                ),
              ],
            ),
          ),
          horizontalSpace(Dimensions.widthSize),
          ElevatedButton(
            onPressed: onTap,
            style: ElevatedButton.styleFrom(
              backgroundColor: CustomColor.primaryLightColor,
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              minimumSize: Size(0, 0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(Dimensions.radius * 0.5),
              ),
            ),
            child: Text(
              buttonText,
              style: TextStyle(
                color: CustomColor.blackColor,
                fontWeight: FontWeight.bold,
                fontSize: Dimensions.headingTextSize5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _messageTab(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(Dimensions.paddingSize * 0.7),
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitleHeading4Widget(
            text:
                "Send us a message and we'll get back to you as soon as possible.",
            color: CustomColor.whiteColor.withOpacity(0.8),
          ),
          verticalSpace(Dimensions.heightSize * 2),
          _inputLabel('Subject'),
          PrimaryTextInputWidget(
            controller: controller.subjectController,
            hintText: 'Enter subject',
            borderColor: CustomColor.primaryLightColor.withOpacity(0.3),
            color: CustomColor.whiteColor.withOpacity(0.05),
          ),
          verticalSpace(Dimensions.heightSize * 1.5),
          _inputLabel('Message'),
          PrimaryTextInputWidget(
            controller: controller.messageController,
            hintText: 'Type your message here...',
            borderColor: CustomColor.primaryLightColor.withOpacity(0.3),
            color: CustomColor.whiteColor.withOpacity(0.05),
            maxLines: 6,
          ),
          verticalSpace(Dimensions.heightSize * 2),
          PrimaryButton(
            title: 'Send Message',
            onPressed: () => controller.handleSendMessage(),
            buttonColor: CustomColor.primaryLightColor,
            borderColor: CustomColor.primaryLightColor,
          ),
        ],
      ),
    );
  }

  Widget _inputLabel(String label) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: TitleHeading4Widget(
        text: label,
        fontWeight: FontWeight.bold,
        color: CustomColor.primaryLightColor,
      ),
    );
  }
}
