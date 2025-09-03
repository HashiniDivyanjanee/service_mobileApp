import 'package:flutter/material.dart';

class ComparisonUtils {
  static Widget buildComparison({
    required double current,
    required double previous,
    String? label,
    required String title,
    required double todayValue,
    required double yesterdayValue,
    required String subtitle1,
    required double value1,
    required int currentCount,
    required int previousCount,
    required IconData icon,
    required Color colors,
  }) {
    if (previous == 0 && current == 0) {
      return Text('$label: 0%', style: const TextStyle(color: Colors.grey));
    }

    double diff = current - previous;
    double percentage = (diff / (previous == 0 ? 1 : previous)) * 100;
    bool isIncrease = diff > 0;

    int countDiff = currentCount - previousCount;
    double countPercentage =
        (countDiff / (previousCount == 0 ? 1 : previousCount)) * 100;
    bool isCountIncrease = countDiff > 0;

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
                current.toStringAsFixed(2),
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              _SummaryRow(
                title: subtitle1,
                value: currentCount.toStringAsFixed(0),
              ),
                 _SummaryRow(
                title: 'Percentage of Count',
                valueWidget: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isIncrease ? Icons.arrow_downward : Icons.arrow_upward,
                      color: isIncrease ? Colors.red : Colors.green,
                      size: 18,
                    ),
                    SizedBox(width: 4),
                    Text(
                      '${countPercentage.abs().toStringAsFixed(1)}%',
                      style: TextStyle(
                        color: isIncrease ? Colors.red : Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              _SummaryRow(
                title: 'Percentage of Value',
                valueWidget: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isIncrease ? Icons.arrow_downward : Icons.arrow_upward,
                      color: isIncrease ? Colors.red : Colors.green,
                      size: 18,
                    ),
                    SizedBox(width: 4),
                    Text(
                      '${percentage.abs().toStringAsFixed(1)}%',
                      style: TextStyle(
                        color: isIncrease ? Colors.red : Colors.green,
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
