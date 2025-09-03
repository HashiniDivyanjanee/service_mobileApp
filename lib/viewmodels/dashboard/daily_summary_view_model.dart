import 'package:flutter/material.dart';
import 'package:freideapos_mobile/Services/dashbord/daily_summary_service.dart';
import 'package:freideapos_mobile/models/reports/daily_summary.dart';
import 'package:intl/intl.dart';

class DailySummaryViewModel extends ChangeNotifier {
  final DailySummaryService _service = DailySummaryService();
  DailySummary? _todaySummary;
  DailySummary? _yesterdaySummary;

  DailySummary? get todaySummary => _todaySummary;
  DailySummary? get yesterdaySummary => _yesterdaySummary;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> loadSummary() async {
    _isLoading = true;
    notifyListeners();

    final today = DateFormat('MM-dd-yyyy').format(DateTime.now());
    final yesterday = DateFormat(
      'MM-dd-yyyy',
    ).format(DateTime.now().subtract(Duration(days: 1)));

    _todaySummary = await _service.fetchDailySummary(today);
    _yesterdaySummary = await _service.fetchDailySummary(yesterday);

    _isLoading = false;   
    notifyListeners();
  }
}
