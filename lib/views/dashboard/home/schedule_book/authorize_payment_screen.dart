import 'package:uniq/widgets/others/custom_back_button.dart';
import 'package:flutter/services.dart';
import '../../../../backend/utils/custom_loading_api.dart';
import '../../../../controller/payment/payment_controller.dart';
import '../../../../utils/basic_widget_imports.dart';
import '../../../../widgets/appbar/primary_appbar.dart';
import '../../../../widgets/buttons/primary_button.dart';
import '../../../../widgets/inputs/text_input_widget.dart';

class AuthorizeGatewayScreen extends StatelessWidget {
  AuthorizeGatewayScreen({super.key});

  final controller = Get.put(PaymentController());
  final passwordKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PrimaryAppBar(
        title: TitleHeading2Widget(
          text: Strings.debitCardPayment,
          color: CustomColor.blackColor,
        ),

        autoLeading: true,
        leading: CustomBackButton(
          onTap: () {
            Get.back();
          },
        ),
      ),
      body: _bodyWidget(context),
    );
  }

  ListView _bodyWidget(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(
        horizontal: Dimensions.marginSizeHorizontal * 0.9,
      ),
      physics: const BouncingScrollPhysics(),
      children: [_inputWidget(context), _buttonWidget(context)],
    );
  }

  Form _inputWidget(BuildContext context) {
    return Form(
      key: passwordKey,
      child: Column(
        children: [
          // verticalSpace(Dimensions.heightSize ),
          TextInputWidget(
            controller: controller.cardNumberController,
            hintText: Strings.cardNumber,
            labelText: "0000 0000 0000 0000",

            keyboardType: TextInputType.number,
            // color: CustomColor.whiteColor,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              CardNumberFormatter(),
            ],
          ),
          // verticalSpace(Dimensions.heightSize),
          TextInputWidget(
            controller: controller.cardExpiryController,
            hintText: Strings.expiryDate,
            // color: CustomColor.whiteColor,
            labelText: "YY/MM",
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              ExpiryDateFormatter(),
            ],
          ),
          // verticalSpace(Dimensions.heightSize),
          TextInputWidget(
            controller: controller.cardCVCController,
            hintText: Strings.cvv,

            // color: CustomColor.whiteColor,
            labelText: "123",
            keyboardType: TextInputType.number,
          ),
        ],
      ),
    );
  }

  Container _buttonWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: Dimensions.marginSizeVertical),
      child: Obx(
        () => controller.isAuthorizeConfirmLoading
            ? const CustomLoadingAPI()
            : PrimaryButton(
                onPressed: () {
                  if (passwordKey.currentState!.validate()) {
                    controller.authorizeConfirmProcess();
                  }
                },
                borderColor: CustomColor.blackColor,
                buttonColor: CustomColor.primaryBGDarkColor,
                title: Strings.confirm,
              ),
      ),
    );
  }
}

class ExpiryDateFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String text = newValue.text.replaceAll(RegExp(r'\D'), '');
    if (text.length > 2) {
      text = "${text.substring(0, 2)}/${text.substring(2)}";
    }
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

class CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digitsOnly = newValue.text.replaceAll(RegExp(r'\D'), '');
    final formatted = digitsOnly.replaceAllMapped(
      RegExp(r".{1,4}"),
      (match) => "${match.group(0)} ",
    );
    return TextEditingValue(
      text: formatted.trim(),
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
