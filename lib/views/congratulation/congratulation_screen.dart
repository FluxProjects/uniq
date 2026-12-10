import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/dimensions.dart';
import '../../custom_assets/assets.gen.dart';
import '../../language/english.dart';
import '../../utils/custom_color.dart';
import '../../utils/size.dart';
import '../../widgets/buttons/primary_button.dart';
import '../../widgets/inputs/title_sub_title_widget.dart';
import '../../widgets/others/custom_image_widget.dart';

class CongratulationScreen extends StatelessWidget {
  const CongratulationScreen({
    super.key,
    required this.title,
    required this.subTitle,
    required this.route,
  });

  final String title, subTitle, route;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (pop, value) async {
        Get.offNamedUntil(route, (route) => false);
      },
      child: Scaffold(
        backgroundColor: CustomColor.blackColor,
        body: _bodyWidget(context),
      ),
    );
  }

  // body widget containing all widget elements
  Widget _bodyWidget(BuildContext context) {
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _imageWidget(context),
                verticalSpace(Dimensions.heightSize * 2),
                _congratulationInfoWidget(context),
                verticalSpace(Dimensions.heightSize * 1.33),
                _buttonWidget(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Container _buttonWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: Dimensions.marginSizeHorizontal),
      child: PrimaryButton(
        title: Strings.okay,
        onPressed: () {
          Get.offNamedUntil(route, (route) => false);
        },
        borderColor: CustomColor.primaryLightColor,
        buttonColor: CustomColor.primaryLightColor,
      ),
    );
  }

  Container _congratulationInfoWidget(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: Dimensions.marginSizeHorizontal),
      child: Column(
        children: [
          TitleSubTitleWidget(
            title: title,
            subTitle: subTitle,
            isCenterText: true,
          ),
        ],
      ),
    );
  }

  //okay image
  CustomImageWidget _imageWidget(BuildContext context) {
    return CustomImageWidget(
      path: Assets.logo.rightPng.path,
      width: MediaQuery.of(context).size.width * 0.59,
      height: MediaQuery.of(context).size.height * 0.3,
    );
  }
}
