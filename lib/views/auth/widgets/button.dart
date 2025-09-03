import 'package:flutter/material.dart';
import 'package:freideapos_mobile/core/constants/color_constants.dart';

class LogInButton extends StatelessWidget {
  final VoidCallback callback;
  final String buttonText;

  const LogInButton({super.key, required this.callback, required this.buttonText});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: callback,
      child: Padding(
        padding: const EdgeInsets.only(top: 50),
        child: Container(
          width: double.infinity,
          height: 48,
          decoration: BoxDecoration(
            color:ColorConstants.primaryColor,
            
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              buttonText,
              style: TextStyle(color: ColorConstants.buttonTextColor, fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ),
    );
  }
}
