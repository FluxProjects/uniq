import 'package:flutter/material.dart';

class CustomLoadingAPI extends StatelessWidget {
  const CustomLoadingAPI({super.key, this.color = Colors.white});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Center(child: CircularProgressIndicator(color: color));
  }
}
