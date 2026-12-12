import 'package:material_ui/material_ui.dart';

const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
const _months = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];
const _monthsLong = [
  'January', 'February', 'March', 'April', 'May', 'June', //
  'July', 'August', 'September', 'October', 'November', 'December',
];

String weekdayShort(DateTime date) => _weekdays[date.weekday - 1];

String monthShort(DateTime date) => _months[date.month - 1];

String monthYear(DateTime date) =>
    '${_monthsLong[date.month - 1]} ${date.year}';

/// e.g. "Mon, 14 Dec 2026".
String formatDate(DateTime date) =>
    '${weekdayShort(date)}, ${date.day} ${monthShort(date)} ${date.year}';

String formatFee(int fee) => '₹$fee';

String formatTime(BuildContext context, DateTime dateTime) =>
    MaterialLocalizations.of(context)
        .formatTimeOfDay(TimeOfDay.fromDateTime(dateTime));

/// Up to two initials, ignoring a leading "Dr." title.
String initialsOf(String name) {
  final parts = name
      .replaceFirst(RegExp(r'^Dr\.?\s+'), '')
      .trim()
      .split(RegExp(r'\s+'))
      .where((part) => part.isNotEmpty)
      .toList();
  if (parts.isEmpty) {
    return '?';
  }
  final first = parts.first[0];
  final last = parts.length > 1 ? parts.last[0] : '';
  return (first + last).toUpperCase();
}

DateTime dateOnly(DateTime dateTime) =>
    DateTime(dateTime.year, dateTime.month, dateTime.day);

// Calendar-day arithmetic; adding a 24h Duration drifts across DST changes.
DateTime addDays(DateTime day, int days) =>
    DateTime(day.year, day.month, day.day + days);

DateTime atTime(DateTime day, TimeOfDay time) =>
    DateTime(day.year, day.month, day.day, time.hour, time.minute);

bool isSameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;
