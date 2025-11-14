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

Future<String?> getMaterialList(DocumentReference? liReference) async {
  // Add your function code here!
  //
  try {
    if (liReference == null) {
      return "⚠️ Missing library reference.";
    }

    // 🔹 Fetch active materials with library filter
    final snapshot = await FirebaseFirestore.instance
        .collection('material')
        .where("ma_status", isEqualTo: "Active")
        .where("ma_liID", isEqualTo: liReference)
        .get();

    if (snapshot.docs.isEmpty) {
      return "📌 Active Material List\n\nNo active materials found.";
    }

    // 🔹 Map materials
    final materials = await Future.wait(snapshot.docs.map((docSnap) async {
      final d = docSnap.data();
      final data = d as Map<String, dynamic>;

      try {
        // Fetch refs
        final mtSnap = await data['ma_mtID']?.get();
        final caSnap = await data['ma_caID']?.get();
        final shSnap = await data['ma_shID']?.get();
        final liSnap = await data['ma_liID']?.get();

        if (mtSnap == null || !mtSnap.exists) return null;
        if (caSnap == null || !caSnap.exists) return null;
        if (shSnap == null || !shSnap.exists) return null;
        if (liSnap == null || !liSnap.exists) return null;

        final mtData = mtSnap.data() as Map<String, dynamic>;
        final caData = caSnap.data() as Map<String, dynamic>;
        final shData = shSnap.data() as Map<String, dynamic>;
        final liData = liSnap.data() as Map<String, dynamic>;

        // Format types
        final formatTypes = <String>[];
        if ((data['ma_coverQty'] ?? 0) > 0) formatTypes.add("Hard Copy");
        if ((data['ma_softQty'] ?? 0) > 0) formatTypes.add("Soft Copy");
        if ((data['ma_audioQty'] ?? 0) > 0) formatTypes.add("Audio Copy");

        // Build output
        String output = "----------------------------------\n";
        output += "Material ID: ${docSnap.id}\n";
        output += "QR: ${data['ma_qr'] ?? 'NA'}\n";
        output += "Title: ${data['ma_title'] ?? 'NA'}\n";
        output += "Author: ${data['ma_author'] ?? 'NA'}\n";
        output += "Description: ${data['ma_description'] ?? 'NA'}\n";
        output += "Copies: ${data['ma_coverQty'] ?? 0}\n";
        output +=
            "Copyright: ${data['ma_copyright'] != null ? dateTimeFormat('y', (data['ma_copyright'] as Timestamp).toDate()) : 'NA'}\n";
        output += "Library Call No: ${data['ma_libraryCall'] ?? 'NA'}\n";
        output += "Status: ${data['ma_status'] ?? 'NA'}\n";
        output +=
            "Library: ${(liData['li_name'] ?? '')} - ${(liData['li_schoolname'] ?? '')}\n";
        output += "Type: ${mtData['mt_name'] ?? 'NA'}\n";
        output += "Category: ${caData['ca_name'] ?? 'NA'}\n";
        output += "Shelf: ${shData['sh_name'] ?? 'NA'}\n";
        if (data['ma_createdAt'] != null) {
          output +=
              "Created At: ${dateTimeFormat('yMMMd', (data['ma_createdAt'] as Timestamp).toDate())}\n";
        }
        output +=
            "Format: ${formatTypes.isNotEmpty ? formatTypes.join(', ') : 'NA'}\n";
        output +=
            "Subjects: ${(data['ma_subjects'] as List?)?.join(', ') ?? 'NA'}\n";
        output += "Cover URL: ${data['ma_coverURL'] ?? 'None'}\n";

        return output;
      } catch (err) {
        debugPrint("Reference fetching error: $err");
        return null;
      }
    }));

    // 🔹 Join valid materials
    String output = "📌 Active Material List\n\n";
    final validMaterials = materials.where((m) => m != null).cast<String>();
    if (validMaterials.isNotEmpty) {
      output += validMaterials.join("\n");
    } else {
      output += "No active materials found.";
    }

    return output;
  } catch (e) {
    debugPrint("getMaterialList Error: $e");
    return "📌 Active Material List\n\nError fetching data.";
  }
}
