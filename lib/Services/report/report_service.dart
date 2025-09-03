import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freideapos_mobile/models/reports/daily_summary.dart';

class ReportService {
  final _firestore = FirebaseFirestore.instance;

  Future<List<DailySummary>> fetchSummariesInRange(
  DateTime from,
  DateTime to,
) async {
  final col = _firestore
      .collection("organization")
      .doc("kVWITMro6mGNSATO586L")
      .collection("mobile_app_summary");

  // build a range‐query on the `date` field
  final q = col
    .where('date', isGreaterThanOrEqualTo: Timestamp.fromDate(from))
    .where('date', isLessThanOrEqualTo:   Timestamp.fromDate(to))
    .orderBy('date');

  final snapshots = await q.get();
  return snapshots.docs
      .map((d) => DailySummary.fromMap(d.data()))
      .toList();
}}
