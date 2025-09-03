import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freideapos_mobile/models/reports/daily_summary.dart';

class DailySummaryService {
  final _firestore = FirebaseFirestore.instance;

  Future<DailySummary?> fetchDailySummary(String dateKey) async {
    try {
      final doc =
          await _firestore
              .collection("organization")
              .doc("kVWITMro6mGNSATO586L")    
              .collection("mobile_app_summary")
              .doc(dateKey)
              .get();
      if (doc.exists) {
        return DailySummary.fromMap(doc.data()!);
      }
      return null;
    } catch (e) {
      print("Error fetching daily summary: $e");
      return null;
    }
  }
}
