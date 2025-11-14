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

Future<String?> insertTransaction(
  BuildContext context,
  DocumentReference? usID,
  String? resourceType,
  String? transactionType,
  String? accession,
  DateTime? useDate,
  DateTime? dateDue,
  DateTime? sessionStart,
  DateTime? sessionEnd,
  String? trformat,
  DocumentReference? liID,
  DocumentReference? maID,
  DocumentReference? drID,
  DocumentReference? coID,
  String? trQr,
  dynamic affectedList,
  DocumentReference? paID,
) async {
  // Add your function code here!
  // Add your function code here!
  //
  try {
    final trRef = FirebaseFirestore.instance.collection('transaction');
    final bool isUtilized = transactionType == "Utilize";
    final String trStatus = isUtilized ? "Utilized" : "Reserved";

    // Prepare payload
    final Map<String, dynamic> payload = {
      "tr_format": trformat,
      "tr_useDate": useDate,
      "tr_dateDue": dateDue,
      "tr_sessionStart": sessionStart,
      "tr_sessionEnd": sessionEnd,
      "tr_type": resourceType,
      "tr_qr": trQr,
      "tr_status": trStatus,
      "tr_createdAt": FieldValue.serverTimestamp(),
      "tr_usID": paID,
      "tr_modifiedBy": usID,
      "tr_liID": liID,
    };

    // Add specific resource reference
    if (resourceType == "Material" && maID != null) {
      payload["tr_maID"] = maID;
      if (trformat == "Hard Copy" && accession?.isNotEmpty == true) {
        payload["tr_accession"] = accession;
      }
    } else if (resourceType == "Discussion Room" && drID != null) {
      payload["tr_drID"] = drID;
    } else if (resourceType == "Computer" && coID != null) {
      payload["tr_coID"] = coID;
    }

    // Insert transaction
    final docRef = await trRef.add(payload);

    // Cancel affected transactions if utilized
    if (isUtilized && affectedList != null && affectedList.isNotEmpty) {
      for (final affected in affectedList) {
        final affectedId = affected["id"];
        if (affectedId == null || affectedId.toString().isEmpty) continue;

        final affectedTrRef = FirebaseFirestore.instance
            .collection("transaction")
            .doc(affectedId);
        final affectedTrSnap = await affectedTrRef.get();
        if (!affectedTrSnap.exists) continue;

        await affectedTrRef.update({
          "tr_status": "Cancelled",
          "tr_remarks": FieldValue.arrayUnion([
            "Your reservation was cancelled due to a scheduling conflict. First come, first served policy applies."
          ]),
          "tr_updatedAt": FieldValue.serverTimestamp(),
          "tr_modifiedBy": usID,
        });

        // Optional: Record audit log for each cancelled transaction
        await FirebaseFirestore.instance.collection("audittrail").add({
          "au_liID": liID,
          "au_usID": usID,
          "au_actionType": "Cancelled",
          "au_status": "Medium",
          "au_description":
              "Reservation (ID: '${affected["tr_qr"]}') was cancelled due to scheduling conflict.",
          "au_device": "N/A",
          "au_ipAddress": "N/A",
          "au_createdAt": FieldValue.serverTimestamp(),
        });
      }
    }

    // Generate and log audit for this new transaction
    final String auditMessage = isUtilized
        ? "Reservation (ID: '$trQr') was marked as utilized${accession?.isNotEmpty == true ? " with Accession: $accession" : ""}."
        : "A new $resourceType reservation was created with ID '$trQr'.";

    await FirebaseFirestore.instance.collection("audittrail").add({
      "au_liID": liID,
      "au_usID": usID,
      "au_actionType": transactionType,
      "au_status": "Medium",
      "au_description": auditMessage,
      "au_device": "N/A",
      "au_ipAddress": "N/A",
      "au_createdAt": FieldValue.serverTimestamp(),
    });

    return docRef.id;
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "⚠️ Failed to insert transaction: $e",
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFFD53333),
      ),
    );
    return "Failed";
  }
}
