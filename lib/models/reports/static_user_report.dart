class StaticUserReport {
  final String uid;
  final double return_value;
  final int return_count;
  final double sale_value;
  final int sale_count;
  final double working_hours;

  StaticUserReport({
    required this.uid,
    required this.return_value,
    required this.return_count,
    required this.sale_value,
    required this.sale_count,
    required this.working_hours,
  });

  factory StaticUserReport.fromMap(String uid, Map<String, dynamic> data) {
    return StaticUserReport(
      return_value: (data['return_value'] ?? 0).toDouble(),
      return_count: data['return_count'] ?? 0,
      sale_value: (data['sale_value'] ?? 0).toDouble(),
      sale_count: data['sale_count'] ?? 0,
      working_hours: (data['work_hours'] ?? 0).toDouble(), 
      uid: uid,
    );
  }
}
