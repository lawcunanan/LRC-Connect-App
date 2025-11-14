// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

//
Future<bool?> checkDate(
  BuildContext context,
  LiOperatingStruct? operatingHours,
  DateTime? date,
  DateTime? time,
) async {
  if (operatingHours == null || date == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Color(0xFFED0B0B),
        content: Text(
          'Not available: Missing schedule or date.',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
    return false;
  }

  if (date.weekday == DateTime.sunday) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Color(0xFFED0B0B),
        content: Text(
          'Not available: Closed on Sunday.',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
    return false;
  }

  final Map<int, Map<String, dynamic>> weekMap = {
    DateTime.monday: operatingHours.ohMonday?.toMap() ?? {},
    DateTime.tuesday: operatingHours.ohTuesday?.toMap() ?? {},
    DateTime.wednesday: operatingHours.ohWednesday?.toMap() ?? {},
    DateTime.thursday: operatingHours.ohThursday?.toMap() ?? {},
    DateTime.friday: operatingHours.ohFriday?.toMap() ?? {},
    DateTime.saturday: operatingHours.ohSaturday?.toMap() ?? {},
  };

  final currentDay = weekMap[date.weekday];

  if (currentDay == null || currentDay.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Color(0xFFED0B0B),
        content: Text(
          'Not available: No operating hours for this day.',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
    return false;
  }

  final isEnabled = currentDay['enabled'] as bool? ?? false;
  if (!isEnabled) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Color(0xFFED0B0B),
        content: Text(
          'Not available: Selected day is closed.',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
    return false;
  }

  if (time != null) {
    final openTime = currentDay['open'] as DateTime?;
    final closeTime = currentDay['close'] as DateTime?;

    if (openTime == null || closeTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Color(0xFFED0B0B),
          content: Text(
            'Not available: Missing open/close time.',
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
      return false;
    }

    final selectedTime = TimeOfDay.fromDateTime(time);
    final open = TimeOfDay.fromDateTime(openTime);
    final close = TimeOfDay.fromDateTime(closeTime);

    final isAfterOpen = selectedTime.hour > open.hour ||
        (selectedTime.hour == open.hour && selectedTime.minute >= open.minute);
    final isBeforeClose = selectedTime.hour < close.hour ||
        (selectedTime.hour == close.hour &&
            selectedTime.minute <= close.minute);

    if (!(isAfterOpen && isBeforeClose)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Color(0xFFED0B0B),
          content: Text(
            'Not available: Time must be between ${open.format(context)} and ${close.format(context)}.',
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
      return false;
    }
  }

  return true;
}
