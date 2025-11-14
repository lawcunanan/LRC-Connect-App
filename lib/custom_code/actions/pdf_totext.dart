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

import 'package:http/http.dart' as http;
import 'package:syncfusion_flutter_pdf/pdf.dart';

Future<String> pdfTotext(BuildContext context, String? pdfUrl) async {
  if (pdfUrl == null || pdfUrl.isEmpty) {
    _showErrorSnackBar(context, "No URL provided.");
    return "";
  }

  try {
    final response = await http.get(Uri.parse(pdfUrl));

    if (response.statusCode != 200) {
      _showErrorSnackBar(context, "Failed to download PDF file.");
      return "";
    }

    final PdfDocument document = PdfDocument(inputBytes: response.bodyBytes);
    String rawText = PdfTextExtractor(document).extractText();
    document.dispose();

    String cleanedText = rawText.replaceAll(RegExp(r'\s+'), ' ').trim();
    return cleanedText;
  } catch (e) {
    _showErrorSnackBar(context, "Error extracting text: $e");
    return "";
  }
}

void _showErrorSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        message,
        style: const TextStyle(color: Colors.white),
      ),
      backgroundColor: Colors.red,
      duration: const Duration(seconds: 4),
    ),
  );
}
