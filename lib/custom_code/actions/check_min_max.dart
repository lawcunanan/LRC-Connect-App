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

Future<bool> checkMinMax(
  BuildContext context,
  DateTime? minTime,
  DateTime? maxTime,
  DateTime? selectedTime,
  DateTime? startTime,
) async {
  if (minTime == null ||
      maxTime == null ||
      selectedTime == null ||
      startTime == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Color(0xFFED0B0B),
        content: Text(
          'Invalid time: One or more required values are missing.',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
    return false;
  }

  // Convert minTime and maxTime to Duration (based on hour/minute only)
  final minDuration = Duration(hours: minTime.hour, minutes: minTime.minute);
  final maxDuration = Duration(hours: maxTime.hour, minutes: maxTime.minute);

  // Add to startTime
  final adjustedMin = startTime.add(minDuration);
  final adjustedMax = startTime.add(maxDuration);

  // Extract only time parts
  final min = TimeOfDay.fromDateTime(adjustedMin);
  final max = TimeOfDay.fromDateTime(adjustedMax);
  final selected = TimeOfDay.fromDateTime(selectedTime);

  final isAfterMin = selected.hour > min.hour ||
      (selected.hour == min.hour && selected.minute >= min.minute);

  final isBeforeMax = selected.hour < max.hour ||
      (selected.hour == max.hour && selected.minute <= max.minute);

  if (!(isAfterMin && isBeforeMax)) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Color(0xFFED0B0B),
        content: Text(
          'Invalid time: Choose between ${min.format(context)} and ${max.format(context)}.',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
    return false;
  }

  return true;
}
