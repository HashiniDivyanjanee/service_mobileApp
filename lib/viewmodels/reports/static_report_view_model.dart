import 'package:flutter/material.dart';
import 'package:freideapos_mobile/Services/report/static_report_service.dart';
import 'package:freideapos_mobile/models/reports/static_user_report.dart';

class StaticReportViewModel extends ChangeNotifier {
  final StaticReportService _staticReportService = StaticReportService();
  List<StaticUserReport> staticUserReport = [];

  Future<void> fetchStaticReportDetails(String dateKey)async{
    final data = await _staticReportService.fetchStaticReportDetails(dateKey);

    staticUserReport = data.map((entry){
      return StaticUserReport.fromMap(entry['id'],entry);
    }).toList();
    notifyListeners();
  }
 }