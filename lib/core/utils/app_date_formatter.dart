import 'package:intl/intl.dart';

class AppDateFormatter {
  static String formatLastUpdated(DateTime dateTime) {
    return DateFormat('MMM d, yyyy • hh:mm a').format(dateTime);
  }

  static String formatHour(DateTime dateTime) {
    return DateFormat('hh:mm a').format(dateTime);
  }

  static String formatDay(DateTime dateTime) {
    return DateFormat('EEEE').format(dateTime);
  }

  static String formatShortDate(DateTime dateTime) {
    return DateFormat('MMM d').format(dateTime);
  }
}