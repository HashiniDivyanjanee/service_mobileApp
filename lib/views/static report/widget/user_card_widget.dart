import 'package:flutter/material.dart';

class UserCardWidget extends StatelessWidget {
  final String title;
  final double value;
  final String subtitle1;
  final String subtitle2;
  final String subtitle3;
  final String subtitle4;
  final double value1;
  final double value2;
  final double value3;
  final double value4;
  final IconData icon;
  final Color colors;

  const UserCardWidget({
    super.key,
    required this.title,
    required this.value,
    required this.subtitle1,
    required this.subtitle2,
    required this.subtitle3,
    required this.subtitle4,
    required this.value1,
    required this.value2,
    required this.value3,
    required this.value4,
    required this.icon,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        elevation: 3,
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,    
                children: [
                  Icon(icon, color: colors),
                  Text(
                    title,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
              SizedBox(height: 12),
              _SummaryRow(title: subtitle1, value: value1.toString()),
              _SummaryRow(title: subtitle2, value: value2.toString()),
              _SummaryRow(title: subtitle3, value: value3.toString()),
              _SummaryRow(title: subtitle4, value: value4.toString()),
              SizedBox(height: 10),

              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  value.toString(),
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String title;
  final String value;

  const _SummaryRow({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(fontSize: 16)),
        Text(
          value,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
