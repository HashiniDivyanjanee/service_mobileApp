import 'package:intl/intl.dart';

class DateUtils {
  static String getTodayDate({String format = 'yyyy-MM-dd HH:mm:ss'}) {
    return DateFormat(format).format(DateTime.now());
  }

  static String formatDate(DateTime date, {String format = 'yyyy-MM-dd'}){
    return DateFormat(format).format(date);
  }
}
