import 'package:flutter/material.dart';
import 'package:freideapos_mobile/core/constants/color_constants.dart';

class CustomTextFormField extends StatelessWidget {
  final String labelText;
  final FormFieldValidator? validator;
  final TextEditingController? controller;
  const CustomTextFormField({
    super.key,
    required this.labelText,
    this.validator, this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: ColorConstants.PrimaryborderColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: ColorConstants.primaryColor),
          ),
          labelText: labelText,
          labelStyle: TextStyle(fontSize: 13, color: ColorConstants.lableTextColor),
        ),
        validator: validator,
      ),
    );
  }
}
