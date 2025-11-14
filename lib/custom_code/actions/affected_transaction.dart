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

Future<dynamic> affectedTransaction(
  BuildContext context,
  String? trType,
  String? trFormat,
  DocumentReference? trMaID,
  DocumentReference? trDrID,
  DocumentReference? trCoID,
  DocumentReference? trLiID,
  DateTime? trDateDue,
  DateTime? trSessionStart,
  DateTime? trSessionEnd,
  String? trID,
  MaterialRecord? maDetails,
) async {
  // Add your function code here!
  String formatDate(dynamic ts) {
    if (ts == null) return "";
    final date = ts is Timestamp ? ts.toDate() : (ts as DateTime);
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  String formatTime(dynamic ts) {
    if (ts == null) return "";
    final date = ts is Timestamp ? ts.toDate() : (ts as DateTime);
    int hour = date.hour;
    String period = hour >= 12 ? "PM" : "AM";
    int hour12 = hour % 12 == 0 ? 12 : hour % 12;
    return "${hour12.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')} $period";
  }

  bool isSameDate(DateTime? d1, DateTime? d2) {
    if (d1 == null || d2 == null) return false;
    return d1.year == d2.year && d1.month == d2.month && d1.day == d2.day;
  }

  final result = {
    "affected": <Map<String, dynamic>>[],
    "available": 0,
    "utilized": 0,
    "utilizedAccessions": <String>[],
    "availableHoldings": <String>[],
    "error": "",
  };

  try {
    final trRef = FirebaseFirestore.instance.collection("transaction");

    final resourceDocRef = {
      "Material": trMaID,
      "Discussion Room": trDrID,
      "Computer": trCoID,
    };

    final resourceFieldMap = {
      "Material": "tr_maID",
      "Discussion Room": "tr_drID",
      "Computer": "tr_coID",
    };

    int utilizedCount = 0;
    List<String> utilizedAccessions = [];
    List<String> availableHoldings = [];

    if (trType == "Material") {
      if (trFormat == "Hard Copy") {
        final utilizedSnap = await trRef
            .where("tr_maID", isEqualTo: resourceDocRef["Material"])
            .where("tr_status", isEqualTo: "Utilized")
            .where("tr_type", isEqualTo: "Material")
            .where("tr_format", isEqualTo: "Hard Copy")
            .get();

        utilizedCount = utilizedSnap.docs.length;

        utilizedAccessions = utilizedSnap.docs
            .map((d) =>
                (d.data() as Map<String, dynamic>)["tr_accession"] as String? ??
                "")
            .where((x) => x.isNotEmpty)
            .toList();

        availableHoldings = (maDetails?.maHoldings ?? [])
            .where((h) =>
                h.hoStatus == "Active" &&
                !utilizedAccessions.contains(h.hoAccess))
            .map((h) => h.hoAccess!)
            .toList();
      } else {
        final snap = await trRef
            .where("tr_maID", isEqualTo: resourceDocRef["Material"])
            .where("tr_status", isEqualTo: "Utilized")
            .where("tr_type", isEqualTo: "Material")
            .where("tr_format", isEqualTo: trFormat)
            .count()
            .get();
        utilizedCount = snap.count ?? 0;
      }
    } else {
      final snap = await trRef
          .where(resourceFieldMap[trType]!, isEqualTo: resourceDocRef[trType])
          .where("tr_status", isEqualTo: "Utilized")
          .where("tr_type", isEqualTo: trType)
          .where("tr_sessionStart", isLessThanOrEqualTo: trSessionEnd)
          .count()
          .get();
      utilizedCount = snap.count ?? 0;
    }

    int available = 0;
    if (trType == "Material") {
      if (trFormat == "Hard Copy") {
        available = ((maDetails?.maCoverQty ?? 0) - utilizedCount)
            .clamp(0, double.infinity)
            .toInt();
      } else if (trFormat == "Soft Copy") {
        available = ((maDetails?.maSoftQty ?? 0) - utilizedCount)
            .clamp(0, double.infinity)
            .toInt();
      } else if (trFormat == "Audio Copy") {
        available = ((maDetails?.maAudioQty ?? 0) - utilizedCount)
            .clamp(0, double.infinity)
            .toInt();
      }
    } else {
      available = utilizedCount >= 1 ? 0 : 1;
    }

    final allAffected = <Map<String, dynamic>>[];

    if (available == 1) {
      Query reservedQuery = trRef
          .where("tr_liID", isEqualTo: trLiID)
          .where("tr_status", isEqualTo: "Reserved")
          .where("tr_type", isEqualTo: trType)
          .where(resourceFieldMap[trType]!, isEqualTo: resourceDocRef[trType]);
      if (trType == "Material") {
        reservedQuery = reservedQuery.where("tr_format", isEqualTo: trFormat);
      }

      final reservedSnap = await reservedQuery.get();
      for (final docSnap in reservedSnap.docs) {
        final data = docSnap.data() as Map<String, dynamic>;
        final shouldInclude = (trType == "Material" &&
                data["tr_useDate"] != null &&
                data["tr_dateDue"] != null &&
                (data["tr_useDate"] as Timestamp)
                    .toDate()
                    .isBefore(trDateDue!)) ||
            (trType != "Material" &&
                data["tr_sessionStart"] != null &&
                trSessionEnd != null &&
                (data["tr_sessionStart"] as Timestamp)
                    .toDate()
                    .isBefore(trSessionEnd!) &&
                isSameDate((data["tr_sessionStart"] as Timestamp).toDate(),
                    trSessionEnd));

        if (shouldInclude && docSnap.id != trID) {
          allAffected.add({
            "id": docSnap.id,
            "tr_type": data["tr_type"],
            "tr_qr": data["tr_qr"] ?? "",
            "tr_usID": data["tr_usID"].path,
            "tr_date": formatDate(data["tr_useDate"]),
            "tr_dateDue": formatDate(data["tr_dateDue"]),
            "tr_sessionStart": formatTime(data["tr_sessionStart"]),
            "tr_sessionEnd": formatTime(data["tr_sessionEnd"]),
            "tr_createdAt": formatDate(data["tr_createdAt"]),
          });
        }
      }

      if (allAffected.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              "⚠️ ${allAffected.length} affected reservation(s) detected.",
              style: const TextStyle(color: Colors.white),
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    } else if (available <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "⚠️ No available resources right now. Please wait or cancel your reservation.",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.red,
        ),
      );
    }

    result["affected"] = allAffected;
    result["available"] = available;
    result["utilized"] = utilizedCount;
    result["utilizedAccessions"] = utilizedAccessions;
    result["availableHoldings"] = availableHoldings;
    return result;
  } catch (e) {
    result["error"] = e.toString();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("⚠️ Error: $e"),
        backgroundColor: Colors.red,
      ),
    );
    return result;
  }
}
