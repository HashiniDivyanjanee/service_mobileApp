import 'package:flutter/material.dart';

class Dashboard_Card extends StatelessWidget {
  final String title;
  final double value;
  final String subtitle1;
  final String subtitle2;
  final double value1;
  final double value2;
  final IconData icon;
  final Color colors;

  const Dashboard_Card({
    super.key,
    required this.title,
    required this.value,
    required this.subtitle1,
    required this.subtitle2,
    required this.value1,
    required this.value2,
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
                  Text(
                    title,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                  Icon(icon, color: colors),
                ],
              ),

              Text(
                value.toString(),
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              _SummaryRow(title: subtitle1, value: value1.toString()),
              _SummaryRow(title: subtitle2, value: value2.toString()),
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
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
