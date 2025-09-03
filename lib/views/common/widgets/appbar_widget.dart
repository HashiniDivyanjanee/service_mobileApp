import 'package:flutter/material.dart';
import 'package:freideapos_mobile/core/constants/color_constants.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String text;
  const AppBarWidget({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        text,
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
      ),
      backgroundColor: ColorConstants.primaryColor,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(80);
}
