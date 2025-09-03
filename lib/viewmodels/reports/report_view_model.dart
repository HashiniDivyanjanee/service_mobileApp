// import 'package:flutter/material.dart';
// import 'package:freideapos_mobile/Services/report/report_service.dart';
// import 'package:freideapos_mobile/models/reports/daily_summary.dart';

// class ReportViewModel extends ChangeNotifier {
//   final ReportService _service = ReportService();

//   DailySummary? _summary;
//   DailySummary? get summary => _summary;

//   bool _isLoading = false;
//   // bool get isLoading => _isLoading;

//   Future<void> loadReport(String type) async {
//     _isLoading = true;
//     notifyListeners();  

//     DateTime now = DateTime.now();
//     DateTime from;
//     DateTime to = now;

//     switch (type) {
//       case "Daily":
//         from = now;
//         break;
//       case "Weekly":
//         from = now.subtract(Duration(days: 6));
//         break;
//       case "Monthly":      
//         from = DateTime(now.year, now.month, 1);
//         break;
//       case "Yearly":
//         from = DateTime(now.year, 1, 1);
//         break;
//       default:
//         from = now;
//     }

// // normalize ‘from’ to start of its day, and ‘to’ to end of its day:
//     from = DateTime(from.year, from.month, from.day, 0, 0, 0);
//     to   = DateTime(to.year,   to.month,   to.day,   23,59,59);

//     final summaries = await _service.fetchSummariesInRange(from, to);

//     double totalSale = 0;
//     double totalReturn = 0;
//     double totalGrn = 0;
//     double salesCount = 0;
//     double returnCount = 0;
//     double grnCount = 0;

//     for (var s in summaries) {
//       totalSale += s.totalSale;
//       totalReturn += s.totalReturn;
//       totalGrn += s.totalGrn;
//       salesCount += s.salesCount;
//       returnCount += s.returnCount;
//       grnCount += s.grnCount;
//     }

//     _summary = DailySummary(
//       totalSale: totalSale,
//       totalReturn: totalReturn,
//       totalGrn: totalGrn,
//       salesCount: salesCount,
//       returnCount: returnCount,
//       grnCount: grnCount,
//     );

//     _isLoading = false;
//     notifyListeners();
//   }
// }


import 'package:flutter/material.dart';
import 'package:freideapos_mobile/Services/report/report_service.dart';
import 'package:freideapos_mobile/models/reports/daily_summary.dart';

class ReportViewModel extends ChangeNotifier {
  final ReportService _service = ReportService();

  DailySummary? currentSummary;
  DailySummary? previousSummary;
  bool isLoading = false;

  Future<void> loadReport(String type) async {
    isLoading = true;
    notifyListeners();

    DateTime now = DateTime.now();
    DateTime currentFrom;
    DateTime currentTo = now;

    switch (type) {
      case "Daily":
        currentFrom = now;
        break;
      case "Weekly":
        currentFrom = now.subtract(Duration(days: 6));
        break;
      case "Monthly":
        currentFrom = DateTime(now.year, now.month, 1);
        break;
      case "Yearly":
        currentFrom = DateTime(now.year, 1, 1);
        break;
      default:
        currentFrom = now;
    }

    final days = currentTo.difference(currentFrom).inDays + 1;
    final previousTo = currentFrom.subtract(Duration(days: 1));
    final previousFrom = previousTo.subtract(Duration(days: days - 1));

    final currentList = await _service.fetchSummariesInRange(currentFrom, currentTo);
    final previousList = await _service.fetchSummariesInRange(previousFrom, previousTo);

    currentSummary = _aggregate(currentList);
    previousSummary = _aggregate(previousList);

    isLoading = false;
    notifyListeners();
  }

  DailySummary _aggregate(List<DailySummary> list) {
    return list.fold(
      DailySummary(
        totalSale: 0,
        totalReturn: 0,
        totalGrn: 0,
        salesCount: 0,
        returnCount: 0,
        grnCount: 0,
      ),
      (acc, item) => DailySummary(
        totalSale: acc.totalSale + item.totalSale,
        totalReturn: acc.totalReturn + item.totalReturn,
        totalGrn: acc.totalGrn + item.totalGrn,
        salesCount: acc.salesCount + item.salesCount,
        returnCount: acc.returnCount + item.returnCount,
        grnCount: acc.grnCount + item.grnCount,
      ),
    );
  }
}
