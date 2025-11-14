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

Future<List<dynamic>> maSection(
  DocumentReference? materialRef,
  DocumentReference? materialTypeRef,
) async {
  if (materialRef == null || materialTypeRef == null) return [];

  try {
    // Fetch material document
    final materialSnap = await materialRef.get();
    if (!materialSnap.exists) return [];

    final materialData = materialSnap.data() as Map<String, dynamic>?;
    if (materialData == null) return [];

    final maSectionData = materialData['ma_section'] ?? {};

    // Fetch material type document
    final mtSnap = await materialTypeRef.get();
    if (!mtSnap.exists) return [];

    final mtData = mtSnap.data() as Map<String, dynamic>?;
    if (mtData == null) return [];

    final mtSections = mtData['mt_section'] as List<dynamic>?;

    if (mtSections == null) return [];

    final List<Map<String, dynamic>> result = [];

    for (final item in mtSections) {
      final sectionName = item['mt_section'];
      final fields = item['fields'] as List<dynamic>?;

      if (sectionName == null || fields == null) continue;

      final sectionFields = fields.map((field) {
        final fieldTitle = field['mt_title'];
        final fieldMarcTag = field['mt_marcTag'];
        final fieldValue = (maSectionData[sectionName] ?? {})[fieldTitle] ?? '';

        return {
          'marcTag': fieldMarcTag,
          'title': fieldTitle,
          'value': fieldValue,
        };
      }).toList();

      result.add({
        'name': sectionName,
        'fields': sectionFields,
      });
    }

    return result;
  } catch (e) {
    print('Error in maSection: $e');
    return [];
  }
}
