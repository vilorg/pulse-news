import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

String formatDateHeader(DateTime date, Locale locale) {
  final formatter = DateFormat.yMMMMd(locale.toLanguageTag());
  return formatter.format(date);
}

String formatTime(DateTime date, Locale locale) {
  final formatter = DateFormat.Hm(locale.toLanguageTag());
  return formatter.format(date);
}

String dateKey(DateTime date) {
  return DateFormat('yyyy-MM-dd').format(date);
}
