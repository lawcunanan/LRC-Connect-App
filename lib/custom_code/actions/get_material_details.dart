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

// Extra imports
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

Future<dynamic> getMaterialDetails(MaterialRecord? maDetails) async {
  if (maDetails == null) return null;

  String formatFirestoreDate(dynamic date, {String pattern = 'MMMM d, yyyy'}) {
    if (date == null) return "";
    try {
      if (date is Timestamp) {
        return DateFormat(pattern).format(date.toDate());
      } else if (date is DateTime) {
        return DateFormat(pattern).format(date);
      }
    } catch (e) {
      return "";
    }
    return "";
  }

  // --- Base material data
  final Map<String, dynamic> materialData = {
    "ma_formats": {},
    "ma_sections": <dynamic>[],
    "ma_holdings": <dynamic>[],
  };

  // --- Check transactions (copies in use)
  final hasCopies = (maDetails.maCoverQty ?? 0) > 0 ||
      (maDetails.maSoftQty ?? 0) > 0 ||
      (maDetails.maAudioQty ?? 0) > 0;

  if (hasCopies) {
    final transactionRef = FirebaseFirestore.instance.collection("transaction");

    final snapshot = await transactionRef
        .where("tr_status", isEqualTo: "Utilized")
        .where("tr_maID", isEqualTo: maDetails.reference)
        .get();

    final transactions = snapshot.docs.map((d) => d.data()).toList();

    // // Adjust holdings
    final holdings = (maDetails.maHoldings ?? [])
        .map((h) =>
            h is MaHoldingsStruct ? h.toMap() : h as Map<String, dynamic>)
        .toList();

    materialData["ma_holdings"] =
        holdings.where((h) => h["ho_status"] == "Active").map((holding) {
      final used = transactions.firstWhere(
        (t) =>
            t["tr_format"] == "Hard Copy" &&
            t["tr_accession"] == holding["ho_access"],
        orElse: () => <String, dynamic>{},
      );

      return {
        ...holding,
        "ho_status": used.isNotEmpty ? "In Use" : "On Shelf",
      };
    }).toList();

    // Compute remaining copies
    final softUsed =
        transactions.where((t) => t["tr_format"] == "Soft Copy").length;
    final audioUsed =
        transactions.where((t) => t["tr_format"] == "Audio Copy").length;
    final coverOnShelf = (materialData["ma_holdings"] as List)
        .where((h) => h["ho_status"] == "On Shelf")
        .length;

    final softRemaining = (maDetails.maSoftQty ?? 0) - softUsed;
    final audioRemaining = (maDetails.maAudioQty ?? 0) - audioUsed;

    (materialData["ma_formats"] as Map)["softCopyStatus"] =
        "${softRemaining.clamp(0, 999)} / ${maDetails.maSoftQty ?? 0}";
    (materialData["ma_formats"] as Map)["audioCopyStatus"] =
        "${audioRemaining.clamp(0, 999)} / ${maDetails.maAudioQty ?? 0}";
    (materialData["ma_formats"] as Map)["coverCopyStatus"] =
        "$coverOnShelf / ${maDetails.maCoverQty ?? 0}";
  }

  // --- Fetch Material Type, Category, Shelf, Library
  if (maDetails.maMtID != null) {
    final mtSnap = await maDetails.maMtID!.get();
    if (mtSnap.exists) {
      final mtData = mtSnap.data() as Map<String, dynamic>;
      materialData["ma_materialType"] = mtData["mt_name"];

      // Build sections
      final sections = <dynamic>[];
      final mtSections = mtData["mt_section"] as List? ?? [];

      for (int idx = 0; idx < mtSections.length; idx++) {
        final item = mtSections[idx] as Map<String, dynamic>;
        final List fields = item["mt_fields"] ?? [];

        final fieldsWithValues = fields
            .map((field) {
              String value = "";

              if (idx == 0) {
                switch (field["mt_title"]) {
                  case "Call Number":
                    value = maDetails.maLibraryCall ?? "";
                    break;
                  case "Title":
                    value = maDetails.maTitle ?? "";
                    break;
                  case "Author":
                    value = maDetails.maAuthor ?? "";
                    break;
                  case "Publisher":
                    value = maDetails.maPublisher ?? "";
                    break;
                  case "Place of Publication":
                    value = maDetails.maPublication ?? "";
                    break;
                  case "Copyright/Publication Year":
                    value = formatFirestoreDate(maDetails.maCopyright);
                    break;
                  case "Pages":
                    value = maDetails.maPages?.toString() ?? "";
                    break;
                  case "ISBN":
                    value = maDetails.maIsbn ?? "";
                    break;
                  case "Language":
                    value = maDetails.maLanguage ?? "";
                    break;
                  case "Description":
                    value = maDetails.maDescription ?? "";
                    break;
                  case "Subject":
                    value = (maDetails.maSubjects ?? []).join(", ");
                    break;
                }
              } else {
                final extraField = (maDetails.maFields ?? []).firstWhere(
                  (f) => f.mtTitle == field["mt_title"],
                  orElse: () => MtFieldsStruct(),
                );

                value = (extraField.mtValue != null &&
                        extraField.mtValue!.isNotEmpty)
                    ? extraField.mtValue!
                    : "";
              }

              return {
                "mt_marcTag": field["mt_marcTag"],
                "mt_title": field["mt_title"],
                "mt_value": value,
              };
            })
            .where((f) =>
                f["mt_value"] != null && f["mt_value"].toString().isNotEmpty)
            .toList();

        if (fieldsWithValues.isNotEmpty) {
          sections.add({
            "mt_section": item["mt_section"],
            "mt_fields": fieldsWithValues,
          });
        }
      }

      materialData["ma_sections"] = sections;
    }
  }

  if (maDetails.maCaID != null) {
    final caSnap = await maDetails.maCaID!.get();
    materialData["ma_category"] = caSnap.exists
        ? (caSnap.data() as Map<String, dynamic>)["ca_name"]
        : "NA";
  }

  if (maDetails.maShID != null) {
    final shSnap = await maDetails.maShID!.get();
    materialData["ma_shelf"] = shSnap.exists
        ? (shSnap.data() as Map<String, dynamic>)["sh_name"]
        : "NA";
  }

  if (maDetails.maDoID != null) {
    final doSnap = await maDetails.maDoID!.get();
    materialData["ma_donor"] = doSnap.exists
        ? (doSnap.data() as Map<String, dynamic>)["do_name"]
        : "NA";
  }

  if (maDetails.maLiID != null) {
    final liSnap = await maDetails.maLiID!.get();
    if (liSnap.exists) {
      final liData = liSnap.data() as Map<String, dynamic>;
      materialData["ma_library"] = liData["li_name"];
      materialData["ma_school"] = liData["li_schoolname"];
      materialData["ma_liStatus"] = liData["li_status"];
      materialData["ma_operation"] =
          liData["li_resources"]["material"]?.toString();
    }
  }

  return materialData;
}
