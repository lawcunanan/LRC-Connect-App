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

import 'package:cloud_firestore/cloud_firestore.dart';

Future<List<dynamic>> patronSummary(
  DocumentReference? liReference,
  String? search,
  bool? penalty,
  bool? sortTotal,
  String? usStatus,
  String? usType,
  DocumentReference? usLibrary,
) async {
  final firestore = FirebaseFirestore.instance;
  final now = DateTime.now();
  final results = <Map<String, dynamic>>[];

  if (liReference == null) return [];

  // Helper to capitalize first letter of each name part
  String _capitalize(String? s) {
    if (s == null || s.isEmpty) return '';
    return s[0].toUpperCase() + s.substring(1).toLowerCase();
  }

  Query usersQuery = firestore
      .collection('users')
      .where('us_liID', isEqualTo: usLibrary)
      .where('us_status', isEqualTo: usStatus)
      .where('us_level', whereIn: ['USR-5', 'USR-6']);

  // Apply usType filter only if not "All"
  if (usType != null && usType != "All") {
    usersQuery = usersQuery.where('us_type', isEqualTo: usType);
  }

  final usersSnap = await usersQuery.get();

  for (final usDoc in usersSnap.docs) {
    final userData = usDoc.data() as Map<String, dynamic>?; // 👈 fixed
    if (userData == null) continue;

    final userRef = usDoc.reference;

    final qrCode = userData['us_qr']?.toString().toLowerCase();
    final fullName =
        '${_capitalize(userData['us_fname'])} ${_capitalize(userData['us_mname'])} ${_capitalize(userData['us_lname'])}';
    final schoolID = userData['us_schoolID'];
    final userType = userData['us_type']; // renamed to avoid shadowing param
    final usPhotoURL = userData['us_photoURL'];
    final usStatusVal = userData['us_status'];

    // Filter by search
    if (search != null && search.trim().isNotEmpty) {
      final lowerSearch = search.trim().toLowerCase();

      if (lowerSearch.startsWith("usr")) {
        if (qrCode == null || !qrCode.contains(lowerSearch)) continue;
      } else {
        if (!fullName.toLowerCase().contains(lowerSearch)) continue;
      }
    }

    // Get transactions by this user
    final trSnap = await firestore
        .collection('transaction')
        .where('tr_liID', isEqualTo: liReference)
        .where('tr_usID', isEqualTo: userRef)
        .get();

    int reserved = 0;
    int utilized = 0;
    int cancelled = 0;
    int completed = 0;
    int overdue = 0;
    int lateReturn = 0;

    for (final trDoc in trSnap.docs) {
      final tr = trDoc.data() as Map<String, dynamic>; // 👈 fixed
      final status = tr['tr_status'];
      final type = tr['tr_type'];
      final dateDue = (tr['tr_dateDue'] as Timestamp?)?.toDate();
      final sessionEnd = (tr['tr_sessionEnd'] as Timestamp?)?.toDate();
      final actualEnd = (tr['tr_actualEnd'] as Timestamp?)?.toDate();

      if (status == 'Reserved') {
        reserved++;
      } else if (status == 'Utilized') {
        utilized++;

        if (type == 'Material') {
          if (dateDue != null && dateDue.isBefore(now)) {
            overdue++;
          }
        } else {
          if (sessionEnd != null && sessionEnd.isBefore(now)) {
            overdue++;
          }
        }
      } else if (status == 'Cancelled') {
        cancelled++;
      } else if (status == 'Completed') {
        completed++;

        if (type == 'Material') {
          if (dateDue != null &&
              actualEnd != null &&
              actualEnd.isAfter(dateDue)) {
            lateReturn++;
          }
        } else {
          if (sessionEnd != null &&
              actualEnd != null &&
              actualEnd.isAfter(sessionEnd)) {
            lateReturn++;
          }
        }
      }
    }

    // Count penalties (reports collection)
    final reSnap = await firestore
        .collection('report')
        .where('re_status', isEqualTo: 'Active')
        .where('re_usID', isEqualTo: userRef)
        .where('re_liID', isEqualTo: liReference)
        .get();

    final penaltyCount = reSnap.docs.length;

    final total = reserved + utilized + cancelled + completed;

    // If total is 0 do not add to results
    if (total == 0) continue;

    // If penalty filter is ON, only include users with penalty > 0
    if (penalty == true && penaltyCount == 0) continue;

    results.add({
      'id': userRef.path,
      'us_fullname': fullName,
      'us_schoolID': schoolID,
      'us_type': userType,
      'us_status': usStatusVal,
      'us_photoURL': usPhotoURL,
      'tr_reserved': reserved,
      'tr_utilized': utilized,
      'tr_cancelled': cancelled,
      'tr_completed': completed,
      'tr_overdue': overdue,
      'tr_lateReturn': lateReturn,
      'tr_total': total,
      're_penalty': penaltyCount,
    });
  }

  // Sort results
  if (sortTotal != null) {
    if (sortTotal == true) {
      // Descending
      results.sort(
        (a, b) => (b['tr_total'] as int).compareTo(a['tr_total'] as int),
      );
    } else {
      // Ascending
      results.sort(
        (a, b) => (a['tr_total'] as int).compareTo(b['tr_total'] as int),
      );
    }
  }

  return results;
}
