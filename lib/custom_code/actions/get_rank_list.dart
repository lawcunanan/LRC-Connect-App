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

import 'package:collection/collection.dart';

Future<List<dynamic>> getRankList(
  String? accessMode,
  String? selectedRole,
  DocumentReference? libraryID,
) async {
  try {
    Query logsQuery = FirebaseFirestore.instance.collection('logs');

    if (libraryID != null) {
      logsQuery = logsQuery.where('lo_liID', isEqualTo: libraryID);
    }

    if (accessMode != null && accessMode.isNotEmpty) {
      logsQuery = logsQuery.where('lo_type', isEqualTo: accessMode);
    }

    final logsSnapshot = await logsQuery.get();
    if (logsSnapshot.docs.isEmpty) return [];

    final Map<String, int> userCountMap = {};
    for (final logDoc in logsSnapshot.docs) {
      final logData = logDoc.data() as Map<String, dynamic>;
      final userRef = logData['lo_usID'] as DocumentReference?;
      if (userRef == null) continue;

      final userId = userRef.id;
      userCountMap[userId] = (userCountMap[userId] ?? 0) + 1;
    }

    final sortedUsers = userCountMap.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    final List<Map<String, dynamic>> rankedUsers = [];

    int rank = 1; // ✅ Start rank counter

    for (final entry in sortedUsers) {
      final userId = entry.key;
      final count = entry.value;

      try {
        final userSnap = await UsersRecord.getDocumentOnce(
          FirebaseFirestore.instance.collection('users').doc(userId),
        );

        if (userSnap == null) continue;
        final userData = userSnap;

        String? usType = userData.usType;

// Role filtering
        if (selectedRole == "Patron" && userData.usLevel != "USR-6") continue;
        if (selectedRole == "Personnel" && userData.usLevel == "USR-6")
          continue;

// Adjust personnel role when multi-library
        if ((selectedRole == "All Type" || selectedRole == "Personnel") &&
            usType == "Personnel") {
          final matchedLib = userData.usLibrary?.firstWhereOrNull(
            (lib) => lib.usLiID?.id == libraryID?.id,
          );
          if (matchedLib == null) continue;
          usType = matchedLib.usType;
        }

        final fullName = [
          userData.usFname,
          userData.usMname,
          userData.usLname,
        ]
            .where((name) => name != null && name.isNotEmpty)
            .join(" ")
            .toLowerCase();

        rankedUsers.add({
          "rank": rank, // ✅ Rank number
          "id": userId,
          "us_name": fullName,
          "us_avatar": userData.usPhotoURL,
          "us_visits": count == 1 ? "1 visit" : "$count visits", // ✅ Visit text
          "us_libraryId": userData.usLiID,
          "us_type": usType,
          "us_schoolID": userData.usSchoolID,
        });

        rank++; // ✅ Increment rank for next user
      } catch (e) {
        debugPrint("Error fetching user $userId: $e");
        continue;
      }
    }

    return rankedUsers;
  } catch (e) {
    debugPrint("getRankList Error: $e");
    return [];
  }
}
