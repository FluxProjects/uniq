import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomImageWidget extends StatelessWidget {
  const CustomImageWidget({
    super.key,
    required this.path,
    this.height = 20.00,
    this.width = 25.00,
    this.scale = 1.0,
    this.borderRadius = BorderRadius.zero,
    this.color,
  });

  final String path;
  final double? height;
  final double? width;
  final double scale;
  final BorderRadiusGeometry? borderRadius;
  final Color? color;

  String getFileExtension(String fileName) {
    try {
      return ".${fileName.split('.').last}";
    } catch (e) {
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final extension = getFileExtension(path);
    return extension == '.svg'
        ? ClipRRect(
            borderRadius: borderRadius!,
            child: SvgPicture.asset(
              path,
              height: height,
              width: width,
              colorFilter: color != null
                  ? ColorFilter.mode(color!, BlendMode.srcIn)
                  : null,
            ),
          )
        : ClipRRect(
            borderRadius: borderRadius!,
            child: Image.asset(
              path,
              scale: scale,
              height: height,
              width: width,
            ),
          );
  }
}
