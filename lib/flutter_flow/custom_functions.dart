import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/auth/firebase_auth/auth_util.dart';

bool? scanCode(
  String? code,
  String? match,
) {
  if (code != null && match != null) {
    // Regular expression to match the format: 3 letters-year-number (e.g., LRC-2023-123)
    RegExp regExp = RegExp(r'^[A-Za-z]{3}-\d{4}-\d+$');

    // Check if the code matches the format
    if (regExp.hasMatch(code)) {
      // Extract the 3 letters part from the code (before the first hyphen)
      String codePrefix = code.split('-')[0];

      // Return true if the codePrefix matches the given match string
      if (codePrefix == match) {
        return true;
      }
    }
  }
  return false;
}

bool? checkType(
  String? type,
  String? value,
) {
  return type == value ? true : false;
}

List<dynamic>? generateResponse(
  int? index,
  List<dynamic>? chatHistory,
) {
  if (index == null ||
      chatHistory == null ||
      index < 0 ||
      index >= chatHistory.length) {
    return chatHistory;
  }

  return chatHistory.sublist(0, index);
}

String? arrayTostring(List<String>? array) {
  if (array == null || array.isEmpty) {
    return null;
  }
  return array.join(', ');
}

String? senteceCase(String? text) {
  // Upppercase the first letter
  if (text == null || text.isEmpty) {
    return text;
  }
  return text[0].toUpperCase() + text.substring(1);
}

DateTime? dueDate(
  int? addDate,
  DateTime? date,
) {
  if (addDate == null || date == null) return null;
  return date.add(Duration(days: addDate));
}

bool? compareDates(
  DateTime? date1,
  DateTime? date2,
  String? type,
) {
  if (date1 == null || date2 == null || type == null) return null;

  if (type == 'day') {
    // Compare only the date (year, month, day)
    final d1 = DateTime(date1.year, date1.month, date1.day);
    final d2 = DateTime(date2.year, date2.month, date2.day);
    return d1.isAtSameMomentAs(d2) || d1.isAfter(d2);
  } else if (type == 'time') {
    final d1 = DateTime(date1.year, date1.month, date1.day);
    final d2 = DateTime(date2.year, date2.month, date2.day);

    if (d1.isAtSameMomentAs(d2)) {
      // Same date, compare time
      final t1 = DateTime(0, 1, 1, date1.hour, date1.minute);
      final t2 = DateTime(0, 1, 1, date2.hour, date2.minute);
      return t1.isAtSameMomentAs(t2) || t1.isAfter(t2);
    } else {
      // Different date, check if date1 is after date2
      return d1.isAfter(d2);
    }
  }

  return null; // Invalid type
}

String? countDuration(
  DateTime? date1,
  DateTime? date2,
  LiOperatingStruct? operating,
) {
  if (date1 == null || date2 == null) return null;

  final diff = date2.difference(date1);

  // 🕒 Case 1: Multi-day duration
  if (date1.year != date2.year ||
      date1.month != date2.month ||
      date1.day != date2.day) {
    final days = diff.inDays.abs() + 1; // include start day
    return '$days ${days == 1 ? 'day' : 'days'}';
  }

  // 🕐 Case 2: Same date, no time -> use operating hours
  if (date1.hour == 0 &&
      date1.minute == 0 &&
      date2.hour == 0 &&
      date2.minute == 0 &&
      operating != null) {
    // Use date1’s weekday, not current day
    final weekday = date1.weekday;

    // Skip Sunday
    if (weekday == DateTime.sunday) return 'Closed Today';

    // Get correct operating map
    Map<String, dynamic>? todayMap;
    switch (weekday) {
      case DateTime.monday:
        todayMap = operating.ohMonday?.toMap();
        break;
      case DateTime.tuesday:
        todayMap = operating.ohTuesday?.toMap();
        break;
      case DateTime.wednesday:
        todayMap = operating.ohWednesday?.toMap();
        break;
      case DateTime.thursday:
        todayMap = operating.ohThursday?.toMap();
        break;
      case DateTime.friday:
        todayMap = operating.ohFriday?.toMap();
        break;
      case DateTime.saturday:
        todayMap = operating.ohSaturday?.toMap();
        break;
    }

    if (todayMap == null || todayMap['enabled'] != true) {
      return 'Closed Today';
    }

    // Extract close timestamp
    final closeTimestamp = todayMap['close'];
    if (closeTimestamp == null) return null;

    // Convert Firestore Timestamp → DateTime
    DateTime closeTime;
    if (closeTimestamp is Timestamp) {
      closeTime = closeTimestamp.toDate();
    } else if (closeTimestamp is DateTime) {
      closeTime = closeTimestamp;
    } else {
      return null;
    }

    // Combine close time with date1’s date (to match same day)
    closeTime = DateTime(
      date1.year,
      date1.month,
      date1.day,
      closeTime.hour,
      closeTime.minute,
      closeTime.second,
    );

    final now = DateTime.now();

    // Only compare if the current date matches date1
    if (now.year == date1.year &&
        now.month == date1.month &&
        now.day == date1.day) {
      final remaining = closeTime.difference(now);

      if (remaining.isNegative) return "Closed";

      final hours = remaining.inHours;
      final minutes = remaining.inMinutes % 60;

      if (hours > 0 && minutes > 0) {
        return '$hours hour${hours > 1 ? 's' : ''} $minutes min${minutes > 1 ? 's' : ''} remaining';
      } else if (hours > 0) {
        return '$hours hour${hours > 1 ? 's' : ''} remaining';
      } else {
        return '$minutes min${minutes > 1 ? 's' : ''} remaining';
      }
    } else {
      // Not the same day — show closing time info
      final formattedClose = DateFormat('h:mm a').format(closeTime);
      return 'Closes at $formattedClose';
    }
  }

  // 🕓 Case 3: Same date and both have time
  final hours = diff.inHours.abs();
  final minutes = diff.inMinutes.abs() % 60;

  if (hours > 0 && minutes > 0) {
    return '$hours hour${hours > 1 ? 's' : ''} $minutes min${minutes > 1 ? 's' : ''}';
  } else if (hours > 0) {
    return '$hours hour${hours > 1 ? 's' : ''}';
  } else {
    return '$minutes min${minutes > 1 ? 's' : ''}';
  }
}

int subtract(
  int? num1,
  int? num2,
) {
  if (num1 == null || num2 == null) return 0;

  return num1 - num2;
}

DateTime? combineDateTime(
  DateTime? date,
  DateTime? time,
) {
  if (date == null || time == null) return null;

  return DateTime(
    date.year,
    date.month,
    date.day,
    time.hour,
    time.minute,
    time.second,
    time.millisecond,
    time.microsecond,
  );
}

List<String>? transactionStatus(
  String? type,
  String? status,
  DateTime? dateUse,
  DateTime? dateDue,
  DateTime? sessionStart,
  DateTime? sessionEnd,
  DateTime? actualEnd,
  DateTime? updatedAt,
) {
  final now = DateTime.now();

  bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  bool isSameDateTime(DateTime a, DateTime b) {
    return a.year == b.year &&
        a.month == b.month &&
        a.day == b.day &&
        a.hour == b.hour &&
        a.minute == b.minute;
  }

  String daysBetween(DateTime from, DateTime to) {
    final ms = to.difference(from).inMilliseconds;
    if (ms < 0) return 'Today';

    String plural(int num, String word) => '$num $word${num == 1 ? '' : 's'}';

    if (ms >= 86400000) {
      final days = ms ~/ 86400000;
      return plural(days, 'day');
    }

    final hours = ms ~/ 3600000;
    final minutes = (ms % 3600000) ~/ 60000;

    if (hours == 0 && minutes == 0) return 'Now';
    if (hours == 0) return plural(minutes, 'min');
    if (minutes == 0) return plural(hours, 'hr');
    return '${plural(hours, 'hr')} ${plural(minutes, 'min')}';
  }

  if (status == "Reserved") {
    if (type == "Material") {
      if (now.isBefore(dateUse!)) {
        return [
          "default",
          daysBetween(now, dateUse),
          "This material reservation will start in ${daysBetween(now, dateUse)}. It is scheduled for use on ${DateFormat('MMMM d, yyyy').format(dateUse)}. Please make sure it is ready before then."
        ];
      } else if (isSameDay(now, dateUse)) {
        return [
          "warning",
          daysBetween(now, dateUse),
          "Today is the start date for this reservation (${DateFormat('MMMM d, yyyy').format(dateUse)}). The material should be in use or picked up soon."
        ];
      } else if (now.isAfter(dateUse)) {
        return [
          "error",
          "Pending Start",
          "This reservation was supposed to start on ${DateFormat('MMMM d, yyyy').format(dateUse)}, but it hasn't started yet. It should be used before ${DateFormat('MMMM d, yyyy').format(dateDue!)} to avoid automatic cancellation."
        ];
      }
    } else {
      if (now.isBefore(sessionStart!)) {
        return [
          "default",
          daysBetween(now, sessionStart),
          "This session will start in ${daysBetween(now, sessionStart)}. Make sure everything is ready by ${DateFormat('MMMM d, yyyy h:mm a').format(sessionStart)}."
        ];
      } else if (isSameDateTime(now, sessionStart)) {
        return [
          "warning",
          daysBetween(now, sessionStart),
          "This session is scheduled to start now (${DateFormat('MMMM d, yyyy h:mm a').format(sessionStart)}). Please proceed accordingly."
        ];
      } else if (now.isAfter(sessionStart)) {
        return [
          "error",
          "Pending Start",
          "This session was supposed to start on ${DateFormat('MMMM d, yyyy h:mm a').format(sessionStart)}, but it hasn’t been marked as started. If not updated by ${DateFormat('MMMM d, yyyy h:mm a').format(sessionEnd!)}, it may be cancelled."
        ];
      }
    }
  } else if (status == "Utilized") {
    if (type == "Material") {
      if (now.isBefore(dateDue!)) {
        return [
          "default",
          daysBetween(now, dateDue),
          "This material is currently in use and should be returned in ${daysBetween(now, dateDue)}. Please return it on time and in good condition."
        ];
      } else if (isSameDay(now, dateDue)) {
        return [
          "warning",
          "Due Today",
          "This material is due for return today (${DateFormat('MMMM d, yyyy').format(dateDue)}). Please return it before the day ends."
        ];
      } else {
        return [
          "error",
          "Overdue",
          "This material was due on ${DateFormat('MMMM d, yyyy').format(dateDue)} and is now overdue. Please return it immediately to avoid penalties."
        ];
      }
    } else {
      if (now.isBefore(sessionEnd!)) {
        return [
          "default",
          daysBetween(now, sessionEnd),
          "This session is currently ongoing. It is expected to end in ${daysBetween(now, sessionEnd)}. Make sure it ends on time."
        ];
      } else {
        return [
          "error",
          "Overdue",
          "This session should have ended on ${DateFormat('MMMM d, yyyy h:mm a').format(sessionEnd)}. Please confirm if it was completed or needs to be closed."
        ];
      }
    }
  } else if (status == "Cancelled") {
    return [
      "error",
      "Cancelled",
      "This transaction has been cancelled. No further actions are needed unless it will be rebooked or rescheduled. Last updated: ${DateFormat('MMMM d, yyyy h:mm a').format(updatedAt!)}."
    ];
  } else if (status == "Completed") {
    if (type == "Material") {
      if (actualEnd!.isBefore(dateDue!)) {
        return [
          "default",
          "Completed Early",
          "The material was returned before the due date. No issues were reported. Good job! Returned at ${DateFormat('MMMM d, yyyy h:mm a').format(actualEnd)}."
        ];
      } else if (isSameDay(actualEnd, dateDue)) {
        return [
          "default",
          "Completed On Time",
          "The material was returned on the scheduled due date (${DateFormat('MMMM d, yyyy h:mm a').format(actualEnd)}). No further action is needed."
        ];
      } else {
        return [
          "error",
          "${daysBetween(dateDue, actualEnd)} Late",
          "The material was returned ${daysBetween(dateDue, actualEnd)} late on ${DateFormat('MMMM d, yyyy h:mm a').format(actualEnd)}. It was supposed to be returned on ${DateFormat('MMMM d, yyyy').format(dateDue)}. Please check if any penalty applies."
        ];
      }
    } else {
      if (actualEnd!.isBefore(sessionEnd!)) {
        return [
          "default",
          "Completed Early",
          "The session ended earlier than scheduled. All activities were completed ahead of time. Ended at ${DateFormat('MMMM d, yyyy h:mm a').format(actualEnd)}."
        ];
      } else if (isSameDateTime(actualEnd, sessionEnd!)) {
        return [
          "default",
          "Completed On Time",
          "The session ended on its scheduled date (${DateFormat('MMMM d, yyyy h:mm a').format(actualEnd)}). All tasks were completed as planned."
        ];
      } else {
        return [
          "error",
          "${daysBetween(sessionEnd, actualEnd)} Late",
          "This session ended ${daysBetween(sessionEnd, actualEnd)} after the scheduled date. It was supposed to end on ${DateFormat('MMMM d, yyyy h:mm a').format(sessionEnd)}, but was actually completed on ${DateFormat('MMMM d, yyyy h:mm a').format(actualEnd)}. Review if delay needs to be recorded."
        ];
      }
    }
  }

  return null;
}

DocumentReference? usRefConverter(String? usRef) {
  if (usRef == null || usRef.isEmpty) return null;
  return FirebaseFirestore.instance.doc(usRef);
}

DocumentReference? caRefConverter(String? caRef) {
  if (caRef == null || caRef.isEmpty) return null;
  return FirebaseFirestore.instance.collection('category').doc(caRef);
}

DocumentReference? mtRefConverter(String? mtRef) {
  if (mtRef == null || mtRef.isEmpty) return null;
  return FirebaseFirestore.instance.collection('materialType').doc(mtRef);
}

DocumentReference? maRefConverter(String? maRef) {
  if (maRef == null || maRef.isEmpty) return null;
  return FirebaseFirestore.instance.collection('material').doc(maRef);
}

DocumentReference? shRefConverter(String? shRef) {
  if (shRef == null || shRef.isEmpty) return null;
  return FirebaseFirestore.instance.collection('shelves').doc(shRef);
}

DocumentReference? coRefConverter(String? coRef) {
  if (coRef == null || coRef.isEmpty) return null;
  return FirebaseFirestore.instance.collection('computers').doc(coRef);
}

DocumentReference? drRefConverter(String? drRef) {
  if (drRef == null || drRef.isEmpty) return null;

  return FirebaseFirestore.instance.collection('discussionrooms').doc(drRef);
}

DocumentReference? trRefConverter(String? trRef) {
  if (trRef == null || trRef.isEmpty) return null;

  return FirebaseFirestore.instance.collection('transaction').doc(trRef);
}

String? reservedList(
  List<TransactionRecord>? transactionRecords,
  String? resourceType,
  String? format,
) {
  if (transactionRecords == null || transactionRecords.isEmpty) return null;

  String result = '🎯📋 **Transaction List** 📋🎯\n\n';

  if (resourceType != null) {
    if (resourceType == 'Material' && format != null) {
      result += 'Resource Type: **$resourceType** _(Format: $format)_\n';
    } else {
      result += 'Resource Type: **$resourceType**\n';
    }
  }

  String formatDuration(Duration duration, {bool material = false}) {
    int days = duration.inDays;
    int hours = duration.inHours % 24;
    int minutes = duration.inMinutes % 60;
    int seconds = duration.inSeconds % 60;

    String plural(int value, String unit) {
      return "$value $unit${value == 1 ? '' : 's'}";
    }

    if (material) {
      // Only show days + hrs
      if (days > 0 && hours > 0)
        return "${plural(days, "day")} ${plural(hours, "hr")}";
      if (days > 0) return plural(days, "day");
      if (hours > 0) return plural(hours, "hr");
      return "0 hr";
    } else {
      // Responsive detailed breakdown
      if (days > 0) {
        String d = plural(days, "day");
        String h = hours > 0 ? " ${plural(hours, "hr")}" : "";
        String m = minutes > 0 ? " ${plural(minutes, "min")}" : "";
        return d + h + m;
      } else if (duration.inHours > 0) {
        String h = plural(hours, "hr");
        String m = minutes > 0 ? " ${plural(minutes, "min")}" : "";
        return h + m;
      } else if (duration.inMinutes > 0) {
        String m = plural(minutes, "min");
        String s = seconds > 0 ? " ${plural(seconds, "sec")}" : "";
        return m + s;
      } else {
        return plural(seconds, "sec");
      }
    }
  }

  for (final tr in transactionRecords) {
    DateTime? start;
    DateTime? end;

    if (resourceType == 'Material') {
      start = tr.trUseDate;
      end = tr.trDateDue;
    } else {
      start = tr.trSessionStart;
      end = tr.trSessionEnd;
    }

    if (start != null && end != null) {
      Duration duration;

      if (resourceType == 'Material') {
        final startDateOnly = DateTime(start.year, start.month, start.day);
        final endDateOnly = DateTime(end.year, end.month, end.day);
        duration = endDateOnly.difference(startDateOnly);

        result +=
            '\nDuration: **${formatDuration(duration, material: true)}**\n';
      } else {
        duration = end.difference(start);

        result += '\nDuration: **${formatDuration(duration)}**\n';
      }

      // Format dates (no lowercase applied)
      final startFormatted = resourceType == 'Material'
          ? DateFormat('MMM d, yyyy').format(start)
          : DateFormat('MMM d, yyyy h:mma').format(start);

      final endFormatted = resourceType == 'Material'
          ? DateFormat('MMM d, yyyy').format(end)
          : DateFormat('MMM d, yyyy h:mma').format(end);

      result += '- Status: **${tr.trStatus}**\n';
      result += '- Start: $startFormatted\n';
      result += '- End: $endFormatted\n';
    }
  }

  result += '\n\n> _! Let me help you pick a date for reservation. 📅_\n\n';
  return result;
}

String? getResourcesDetails(
  MaterialRecord? material,
  DiscussionroomsRecord? discussionroom,
  ComputersRecord? computer,
) {
  String details = '';

  // ➕ Current Resource Details
  String currentResource = '';
  if (material != null) {
    currentResource = 'Material';
  } else if (computer != null) {
    currentResource = 'Computer';
  } else if (discussionroom != null) {
    currentResource = 'Discussion Room';
  }

  details += '\n🔎 **Current Resource**: $currentResource\n\n';

  // 🛆 Material details
  if (material != null) {
    details += '**🛆 Resource: Material**\n';
    details += '- QR: ${material.maQr}\n';
    details += '- Title: ${material.maTitle}\n';
    details += '- Author: ${material.maAuthor}\n';
    details += '- Publisher: ${material.maPublisher}\n';
    details += '- Publication: ${material.maPublication}\n';
    details += '- Library Call No: ${material.maLibraryCall}\n';
    details += '- ISBN: ${material.maIsbn}\n';
    details += '- Pages: ${material.maPages}\n';
    details += '- Size: ${material.maSize}\n';
    details += '- Language: ${material.maLanguage}\n';
    details += '- Status: ${material.maStatus}\n';

    // Copyright
    if (material.maCopyright != null) {
      details +=
          '- Copyright: ${DateFormat.yMMMMd().format(material.maCopyright!)}\n';
    }

    // Subjects
    if (material.maSubjects.isNotEmpty) {
      details += '- Subjects: ${material.maSubjects.join(", ")}\n';
    }

    // Description
    if (material.maDescription.isNotEmpty) {
      details += '- Description: ${material.maDescription}\n';
    }

    // Quantities
    details += '- Audio Qty: ${material.maAudioQty}\n';
    details += '- Cover Qty: ${material.maCoverQty}\n';
    details += '- Soft Qty: ${material.maSoftQty}\n';

    // URLs
    details += '- Cover URL: ${material.maCoverURL}\n';
    details += '- Audio URL: ${material.maAudioURL}\n';
    details += '- Softcopy URL: ${material.maSoftURL}\n';

    // Fields
    if (material.maFields.isNotEmpty) {
      details += '\n**Additional Fields:**\n';
      for (final field in material.maFields) {
        details += '- ${field.mtTitle}: ${field.mtValue}\n';
      }
    }

    // Holdings
    if (material.maHoldings.isNotEmpty) {
      details += '\n**Holdings:**\n';
      for (final holding in material.maHoldings) {
        details +=
            '- Accession: ${holding.hoAccess}, Copy: ${holding.hoCopy}, Volume: ${holding.hoVolume}\n';
      }
    }
  } else if (computer != null) {
    details += '**🖥 Resource: Computer**\n';
    details += '- Name: ${computer.coName}\n';
    details += '- Asset Tag: ${computer.coAssetTag}\n';
    details += '- Specs: ${computer.coSpecifications}\n';
    details += '- Description: ${computer.coDescription}\n';
    details += '- Photo: ${computer.coPhotoURL}\n';
    if (computer.coMinDuration != null && computer.coMaxDuration != null) {
      details +=
          '- Duration: ${DateFormat.jm().format(computer.coMinDuration!)} - ${DateFormat.jm().format(computer.coMaxDuration!)}\n';
    }
    if (computer.coUpdatedAt != null) {
      details +=
          '- Updated At: ${DateFormat.yMMMd().add_jm().format(computer.coUpdatedAt!)}\n';
    }
  } else if (discussionroom != null) {
    details += '**🏛 Resource: Discussion Room**\n';
    details += '- Name: ${discussionroom.drName}\n';
    details += '- Capacity: ${discussionroom.drCapacity}\n';
    details += '- Equipment: ${discussionroom.drEquipment}\n';
    details += '- Description: ${discussionroom.drDescription}\n';
    details += '- Photo: ${discussionroom.drPhotoURL}\n';
    if (discussionroom.drMinDuration != null &&
        discussionroom.drMaxDuration != null) {
      details +=
          '- Duration: ${DateFormat.jm().format(discussionroom.drMinDuration!)} - ${DateFormat.jm().format(discussionroom.drMaxDuration!)}\n';
    }
    if (discussionroom.drUpdatedAt != null) {
      details +=
          '- Updated At: ${DateFormat.yMMMd().add_jm().format(discussionroom.drUpdatedAt!)}\n';
    }
  }

  return details;
}

String? logsDuration(
  DateTime? timeIn,
  DateTime? timeOut,
) {
  if (timeIn == null) return null;

  final endTime = timeOut ?? DateTime.now();
  final duration = endTime.difference(timeIn);

  final days = duration.inDays;
  final hours = duration.inHours % 24;
  final minutes = duration.inMinutes % 60;

  List<String> parts = [];
  if (days > 0) parts.add('$days day${days > 1 ? 's' : ''}');
  if (hours > 0) parts.add('$hours hour${hours > 1 ? 's' : ''}');
  if (minutes > 0) parts.add('$minutes min${minutes > 1 ? 's' : ''}');

  return parts.isNotEmpty ? parts.join(' ') : 'Just now';
}

DocumentReference? liRefConverter(String? id) {
  if (id == null || id.isEmpty) return null;
  return FirebaseFirestore.instance.collection('library').doc(id);
}

bool? isAlmostSame(
  String? search,
  String? value,
) {
  if (search == null || value == null) return false;

  search = search.toLowerCase().trim();
  value = value.toLowerCase().trim();

  // Optional: if exact match
  if (search == value) return true;

  // Optional: if one contains the other
  if (search.contains(value) || value.contains(search)) return true;

  // Use Levenshtein distance
  int levenshtein(String s, String t) {
    if (s == t) return 0;
    if (s.isEmpty) return t.length;
    if (t.isEmpty) return s.length;

    List<List<int>> matrix = List.generate(
      s.length + 1,
      (i) => List<int>.filled(t.length + 1, 0),
    );

    for (int i = 0; i <= s.length; i++) matrix[i][0] = i;
    for (int j = 0; j <= t.length; j++) matrix[0][j] = j;

    for (int i = 1; i <= s.length; i++) {
      for (int j = 1; j <= t.length; j++) {
        int cost = (s[i - 1] == t[j - 1]) ? 0 : 1;
        matrix[i][j] = [
          matrix[i - 1][j] + 1,
          matrix[i][j - 1] + 1,
          matrix[i - 1][j - 1] + cost
        ].reduce(math.min);
      }
    }

    return matrix[s.length][t.length];
  }

  int distance = levenshtein(search, value);
  double similarity = 1 - (distance / math.max(search.length, value.length));

  return similarity >= 0.7; // 70% similarity threshold
}

int? textTonumber(String? numText) {
  if (numText == null || numText.trim().isEmpty) return null;

  final parsed = int.tryParse(numText.trim());
  return parsed;
}

bool? compareDateOnly(
  DateTime? date1,
  DateTime? date2,
) {
  if (date1 == null || date2 == null) return null;

  final d1 = DateTime(date1.year, date1.month, date1.day);
  final d2 = DateTime(date2.year, date2.month, date2.day);

  return d1.isAfter(d2);
}

bool? checkUsLibraryMatch(
  List<UsLibraryStruct>? usLibrary,
  String? usType,
  DocumentReference? liReference,
) {
  if (usLibrary == null || liReference == null) return false;

  return usLibrary.any(
    (lib) =>
        lib.usLiID?.path == liReference.path &&
        (usType == null || usType.isEmpty || usType == lib.usType),
  );
}

String? formatPrevDueDatesNC(List<DateTime>? prevDueDate) {
  if (prevDueDate == null || prevDueDate.isEmpty) {
    return null;
  }

  final DateFormat formatter = DateFormat('MMM dd, yyyy');
  List<String> lines = [];

  for (int i = 0; i < prevDueDate.length; i++) {
    if (i == 0) {
      lines.add("📌 Original Due Date: ${formatter.format(prevDueDate[i])}");
    } else {
      lines.add("🔄 Renewal $i: ${formatter.format(prevDueDate[i])}");
    }
  }

  return lines.join("\n\n");
}

bool? checkNull(dynamic value) {
  if (value == null) {
    return true; // ✅ it is null
  }

  // If it's a String, also check empty
  if (value is String && value.trim().isEmpty) {
    return true;
  }

  // If it's a List, check if empty
  if (value is List && value.isEmpty) {
    return true;
  }

  // If it's a Map, check if empty
  if (value is Map && value.isEmpty) {
    return true;
  }

  return false; // ✅ not null/empty
}

DateTime? yearFormat(int? year) {
  if (year == null) return null;

  // Convert year to string to check its length
  final yearStr = year.toString();

  if (yearStr.length == 4) {
    return DateTime(year, 1, 1);
  }

  return null;
}

bool? isInsideLibrary(
  LatLng? origin,
  LatLng? destination,
) {
  if (origin == null || destination == null) return false;

  const earthRadius = 6371000; // meters
  final dLat = (destination.latitude - origin.latitude) * (math.pi / 180);
  final dLon = (destination.longitude - origin.longitude) * (math.pi / 180);

  final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
      math.cos(origin.latitude * math.pi / 180) *
          math.cos(destination.latitude * math.pi / 180) *
          math.sin(dLon / 2) *
          math.sin(dLon / 2);

  final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
  final distance = earthRadius * c;

  // ✅ Check if inside radius (e.g., 100m)
  return distance <= 10;
}

String? latlngToString(LatLng? latLng) {
  if (latLng == null) return null;
  return '${latLng.latitude},${latLng.longitude}';
}

LatLng? stringTolatlng(String? latlng) {
  if (latlng == null || latlng.isEmpty) return null;
  try {
    final parts = latlng.split(',');
    if (parts.length != 2) return null;

    final lat = double.tryParse(parts[0].trim());
    final lng = double.tryParse(parts[1].trim());

    if (lat == null || lng == null) return null;

    return LatLng(lat, lng);
  } catch (e) {
    return null;
  }
}

DateTime? todayDate(DateTime? date) {
  if (date == null) return null;

  final today = DateTime.now();

  return DateTime(today.year, today.month, today.day, 0, 0, 0);
}

String? calculatePastDue(List<TrPastDueDateStruct>? mapastDueDates) {
  if (mapastDueDates == null || mapastDueDates.isEmpty) return null;

  final List<String> results = [];

  for (final entry in mapastDueDates) {
    final previousDue = entry.previousDue;
    final renewedAt = entry.renewedAt;

    if (previousDue == null || renewedAt == null) continue;

    // ✅ Force dynamic type to safely check .toDate() at runtime
    final dynamic prevValue = previousDue;
    final dynamic renewedValue = renewedAt;

    final prevDue = prevValue is Timestamp
        ? prevValue.toDate()
        : (prevValue is DateTime
            ? prevValue
            : DateTime.tryParse(prevValue.toString()) ?? DateTime.now());

    final renewed = renewedValue is Timestamp
        ? renewedValue.toDate()
        : (renewedValue is DateTime
            ? renewedValue
            : DateTime.tryParse(renewedValue.toString()) ?? DateTime.now());

    // ✅ Remove time (keep only date)
    final prevDateOnly = DateTime(prevDue.year, prevDue.month, prevDue.day);
    final renewedDateOnly = DateTime(renewed.year, renewed.month, renewed.day);

    // ✅ Compute difference in days
    final diffDays = renewedDateOnly.difference(prevDateOnly).inDays;

    final formatted = DateFormat('dd MMM yyyy').format(prevDateOnly);

    if (renewedDateOnly.isAfter(prevDateOnly)) {
      final label = diffDays == 1
          ? '• $formatted (Overdue for 1 day)'
          : '• $formatted (Overdue for $diffDays days)';
      results.add(label);
    } else {
      results.add('• $formatted');
    }
  }

  // ✅ Join with newlines for better display
  return results.join('\n');
}

bool? isToday(
  DateTime? date,
  DateTime? time,
) {
  if (date == null) return false;

  final now = DateTime.now();

  // Case 1: Compare only the date (if time is null)
  if (time == null) {
    return now.year == date.year &&
        now.month == date.month &&
        now.day == date.day;
  }

  // Case 2: Compare full DateTime (if both not null)
  final combined = DateTime(
    date.year,
    date.month,
    date.day,
    time.hour,
    time.minute,
    time.second,
  );

  return now.year == combined.year &&
      now.month == combined.month &&
      now.day == combined.day &&
      now.hour == combined.hour &&
      now.minute == combined.minute;
}
