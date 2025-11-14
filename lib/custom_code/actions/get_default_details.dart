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

Future<String> getDefaultDetails(
  DocumentReference? usID,
  String? usType,
  String? usLevel,
  DocumentReference? liID,
  bool? withFaqs,
) async {
  // Add your function code here!
  try {
    if (usID == null || liID == null) {
      return "⚠️ Missing user or library reference.";
    }

    // 🔹 Fetch user data
    DocumentSnapshot usSnap = await usID.get();
    if (!usSnap.exists) {
      return "⚠️ User not found.";
    }
    final userdetails = UsersRecord.fromSnapshot(usSnap);

    // 🔹 Fetch library data
    DocumentSnapshot liSnap = await liID.get();
    final libraryData =
        liSnap.exists ? liSnap.data() as Map<String, dynamic> : {};

    // 🔹 Fetch FAQs if needed
    List<FaqsRecord> faqs = [];
    if (withFaqs == true) {
      final faqsSnap = await FirebaseFirestore.instance
          .collection('faqs')
          .where("fa_liID", isEqualTo: liID)
          .where("fa_status", isEqualTo: "Active")
          .get();

      faqs = faqsSnap.docs.map((doc) => FaqsRecord.fromSnapshot(doc)).toList();
    }

    // 📝 Build Output
    String output = "📑 User Details\n\n";
    output += "Email: ${userdetails.usEmail}\n";
    output += "UID: ${userdetails.reference.id}\n";
    output +=
        "Name: ${userdetails.usFname} ${userdetails.usMname} ${userdetails.usSuffix} ${userdetails.usLname}\n";
    output += "Birthday: ${dateTimeFormat('yMMMd', userdetails.usBirthday)}\n";
    output += "Sex: ${userdetails.usSex}\n";
    output += "Type: ${userdetails.usType}\n";
    output += "Status: ${userdetails.usStatus}\n";
    output += "Level: ${userdetails.usLevel}\n";
    output += "Phone: ${userdetails.usPhoneNumber}\n";
    output += "Course: ${userdetails.usProgram}\n";
    output += "Year: ${userdetails.usYear}\n";
    output += "Track(SHS): ${userdetails.usTracks}\n";
    output += "Strand(SHS): ${userdetails.usStrand}\n";
    output += "Institute(College): ${userdetails.usInstitute}\n";
    output += "Program(College): ${userdetails.usProgram}\n";
    output += "Section: ${userdetails.usSection}\n";
    output +=
        "Address: ${userdetails.usStreet}, ${userdetails.usBarangay}, ${userdetails.usMunicipal}, ${userdetails.usProvince}\n";
    output += "QR: ${userdetails.usQr}\n";
    output += "PhotoURL: ${userdetails.usPhotoURL}\n";
    output +=
        "Created At: ${dateTimeFormat('yMMMd', userdetails.usCreatedAt)} ${dateTimeFormat('jm', userdetails.usCreatedAt)}\n";
    output +=
        "Updated At: ${dateTimeFormat('yMMMd', userdetails.usUpdatedAt)} ${dateTimeFormat('jm', userdetails.usUpdatedAt)}\n\n";

    output += "🏛️ Library Details\n\n";
    output += "Name: ${libraryData['li_name'] ?? ''}\n";
    output += "Description: ${libraryData['li_description'] ?? ''}\n";
    output += "Email: ${libraryData['li_email'] ?? ''}\n";
    output += "Phone: ${libraryData['li_phone'] ?? ''}\n";
    output +=
        "School: ${libraryData['li_schoolname'] ?? ''} (${libraryData['li_schoolID'] ?? ''})\n";
    output += "Address: ${libraryData['li_address'] ?? ''}\n";
    output += "LatLng: ${libraryData['li_latlng'] ?? ''}\n";
    output += "QR: ${libraryData['li_qr'] ?? ''}\n";
    output += "PhotoURL: ${libraryData['li_photoURL'] ?? ''}\n";
    output += "Status: ${libraryData['li_status'] ?? ''}\n";
    if (libraryData['li_createdAt'] != null) {
      final ts = (libraryData['li_createdAt'] as Timestamp).toDate();
      output +=
          "Created At: ${dateTimeFormat('yMMMd', ts)} ${dateTimeFormat('jm', ts)}\n\n";
    }

    output += "📖 Borrowing Rules\n\n";
    if (libraryData['li_borrowing'] != null) {
      final borrow = libraryData['li_borrowing'] as Map<String, dynamic>;
      if (borrow['br_administrator'] != null) {
        output +=
            "Administrator – Reserved / Utilized Days Range: ${borrow['br_administrator']['borrowDays']}, Max Items: ${borrow['br_administrator']['maxItems']}\n";
      }
      if (borrow['br_faculty'] != null) {
        output +=
            "Faculty – Reserved / Utilized Days Range: ${borrow['br_faculty']['borrowDays']}, Max Items: ${borrow['br_faculty']['maxItems']}\n";
      }
      if (borrow['br_student'] != null) {
        output +=
            "Student – Reserved / Utilized Days Range: ${borrow['br_student']['borrowDays']}, Max Items: ${borrow['br_student']['maxItems']}\n";
      }
    }
    output += "\n";

    output += "🕒 Operating Hours\n\n";
    if (libraryData['li_operating'] != null) {
      final operating = libraryData['li_operating'] as Map<String, dynamic>;
      operating.forEach((day, data) {
        final d = data as Map<String, dynamic>;
        if (d['enabled'] == true) {
          final open = (d['open'] as Timestamp).toDate();
          final close = (d['close'] as Timestamp).toDate();
          output +=
              "$day: ${dateTimeFormat('jm', open)} - ${dateTimeFormat('jm', close)}\n";
        } else {
          output += "$day: Closed\n";
        }
      });
    }
    output += "\n";

    if (withFaqs == true && faqs.isNotEmpty) {
      output += "📌 FAQs\n\n";
      for (var i = 0; i < faqs.length; i++) {
        output +=
            "${i + 1}. Q: ${faqs[i].faQuestion}\n   A: ${faqs[i].faAnswer}\n\n";
      }
    }

    return output;
  } catch (e) {
    debugPrint("Error fetching default details: $e");
    return "📑 User Details\n\nError fetching data.";
  }
}
