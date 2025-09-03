import 'package:flutter/material.dart';
import 'package:freideapos_mobile/core/constants/color_constants.dart';

class ListTileDash extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback callback;

  const ListTileDash({super.key, required this.title, required this.icon, required this.callback});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: ColorConstants.secondaryColor, size: 30),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w500)),
      trailing: Icon(Icons.arrow_right, size: 30, color: ColorConstants.secondaryColor,),
      onTap: callback,
    );
  }
}
