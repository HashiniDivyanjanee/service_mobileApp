import 'package:flutter/material.dart';
import 'package:freideapos_mobile/core/constants/color_constants.dart';

class ButtonText extends StatelessWidget {
  final String buttonText;
  final VoidCallback onTap;
  const ButtonText({super.key, required this.buttonText, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: GestureDetector(
          onTap: onTap,
          child: Text(
            buttonText,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: ColorConstants.primaryColor,
            ),
          ),
        ),
      ),
    );
  }
}
