import 'package:flutter/material.dart';

class Dashboard_Card_Widget extends StatelessWidget {
  final String title;
  final double todayValue;
  final double yesterdayValue;
  final String subtitle1;
  final double value1;
  final IconData icon;
  final Color colors;

  const Dashboard_Card_Widget({
    super.key,
    required this.title,
    required this.todayValue,
    required this.yesterdayValue,
    required this.subtitle1,
    required this.value1,
    required this.icon,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    double percentChange = 0;
    if (yesterdayValue > 0) {
      percentChange = ((todayValue - yesterdayValue) / yesterdayValue) * 100;
    }

    final bool isIncrease = percentChange >= 0;
    final arrowIcon = Icon(
      isIncrease ? Icons.arrow_upward : Icons.arrow_downward,
      color: isIncrease ? Colors.green : Colors.red,
      size: 18,
    );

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
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Icon(icon, color: colors),
                ],
              ),
              Divider(color: Colors.grey, thickness: 0.75),
              Text(
                todayValue.toStringAsFixed(2),
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              _SummaryRow(title: subtitle1, value: value1.toStringAsFixed(0)),
              _SummaryRow(
                title: 'Percentage Change',
                valueWidget: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    arrowIcon,
                    SizedBox(width: 4),
                    Text(
                      '${percentChange.abs().toStringAsFixed(1)}%',
                      style: TextStyle(
                        color: isIncrease ? Colors.green : Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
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
  final String? value;
  final Widget? valueWidget;

  const _SummaryRow({
    super.key,
    required this.title,
    this.value,
    this.valueWidget,
  });

  @override
  Widget build(BuildContext context) {
    final displayWidget =
        valueWidget ??
        Text(
          value ?? '',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [Text(title, style: TextStyle(fontSize: 16)), displayWidget],
    );
  }
}
