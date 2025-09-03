import 'package:cloud_firestore/cloud_firestore.dart';

class StaticReportService {
  final _firestore = FirebaseFirestore.instance;

  Future<List<Map<String, dynamic>>> fetchStaticReportDetails(
    String dateKey,
  ) async {
    try {
      final snapshot =
          await _firestore
              .collection("organization")
              .doc("kVWITMro6mGNSATO586L")
              .collection("mobile_app_summary")
              .doc(dateKey)
              .collection("user")
              .get();

      return snapshot.docs.map((doc) {
        return {'id': doc.id, ...doc.data()};
      }).toList();
    } catch (e) {
      print("Error fetching reports: $e");
      return [];
    }
  }
}
