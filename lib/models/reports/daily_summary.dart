class DailySummary {
  final double totalSale;
  final double totalReturn;
  final double totalGrn;
  final double salesCount;
  final double returnCount;
  final double grnCount;
  // final DateTime date;

  DailySummary({
    required this.totalSale,
    required this.totalReturn,
    required this.totalGrn,
    required this.salesCount,
    required this.returnCount,
    required this.grnCount,
    // required this.date,
  });

  factory DailySummary.fromMap(Map<String, dynamic> map) {
    return DailySummary(
      totalSale: (map['total_sale'] ?? 0).toDouble(),
      totalReturn: (map['total_return'] ?? 0).toDouble(),
      totalGrn: (map['total_grn'] ?? 0).toDouble(),
      salesCount: (map['sales_count'] ?? 0).toDouble(),
      returnCount: (map['return_count'] ?? 0).toDouble(),
      grnCount: (map['grn_count'] ?? 0).toDouble(),
      // date: DateTime.tryParse(map['date'].toString()) ?? DateTime.now(),
    );
  }

  factory DailySummary.empty() {
    return DailySummary(
      totalSale: 0,
      totalReturn: 0,
      totalGrn: 0,
      salesCount: 0, 
      returnCount: 0,
      grnCount: 0,
    );
  }
}
