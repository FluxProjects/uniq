import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/custom_color.dart';
import '../../utils/custom_style.dart';
import '../../utils/dimensions.dart';

class ParlourDropDown extends StatelessWidget {
  final RxString selectMethod;
  final List<String> itemsList;
  final void Function(String?)? onChanged;

  const ParlourDropDown({
    required this.itemsList,
    super.key,
    required this.selectMethod,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        height: Dimensions.inputBoxHeight * 0.75,
        decoration: BoxDecoration(
          border: Border.all(
            color: CustomColor.primaryLightColor.withValues(alpha: 0.4),
            width: 1,
          ),
          borderRadius: BorderRadius.circular(Dimensions.radius * 0.7),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton2(
            hint: Padding(
              padding: EdgeInsets.only(left: Dimensions.paddingSize * 0.5),
              child: Text(
                selectMethod.value,
                style: GoogleFonts.inter(
                  fontSize: Dimensions.headingTextSize6 + 2,
                  fontWeight: FontWeight.w400,
                  color: Get.isDarkMode
                      ? CustomColor.primaryDarkTextColor.withValues(alpha: .30)
                      : CustomColor.primaryLightTextColor.withValues(
                          alpha: .30,
                        ),
                ),
              ),
            ),
            underline: Container(),
            dropdownStyleData: DropdownStyleData(
              decoration: BoxDecoration(color: CustomColor.primaryLightColor),
            ),
            items: itemsList.map<DropdownMenuItem<String>>((value) {
              return DropdownMenuItem<String>(
                value: value.toString(),
                child: Text(
                  value.toString(),
                  style: CustomStyle.lightHeading5TextStyle,
                ),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ),
    );
  }
}
