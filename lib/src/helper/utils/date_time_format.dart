import 'package:intl/intl.dart';

dateTimeFormat(String utc, String format) {
  String convertedDate;
  try {
    var dateFormat = DateFormat(format);
    var utcDate = dateFormat.format(DateTime.parse(utc));
    var localDate = dateFormat.parse(utcDate, true).toLocal().toString();
    convertedDate = dateFormat.format(DateTime.parse(localDate));
  } catch (e) {
    convertedDate = "";
  }
  return convertedDate;
}

getCurrentDate(String format) {
  DateTime now = DateTime.now();
  String formattedDate = DateFormat(format).format(now);
  return formattedDate;
}
