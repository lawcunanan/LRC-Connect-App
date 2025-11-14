// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:screen_protector/screen_protector.dart'; // ✅ modern replacement

class PreviewPDF extends StatefulWidget {
  const PreviewPDF({
    super.key,
    this.width,
    this.height,
    this.pdfURL,
  });

  final double? width;
  final double? height;
  final String? pdfURL;

  @override
  State<PreviewPDF> createState() => _PreviewPDFState();
}

class _PreviewPDFState extends State<PreviewPDF> {
  final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();
  final PdfViewerController _pdfController = PdfViewerController();
  int _currentPage = 0;
  int _totalPages = 0;

  @override
  void initState() {
    super.initState();
    _secureScreen();
  }

  Future<void> _secureScreen() async {
    try {
      await ScreenProtector.preventScreenshotOn(); // ✅ block screenshots
      await ScreenProtector
          .protectDataLeakageOn(); // ✅ block recording/mirroring
    } catch (e) {
      debugPrint("Screen protect failed: $e");
    }
  }

  @override
  void dispose() {
    // ✅ Restore defaults when leaving
    ScreenProtector.preventScreenshotOff();
    ScreenProtector.protectDataLeakageOff();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      child: Stack(
        children: [
          SfPdfViewer.network(
            widget.pdfURL ?? '',
            key: _pdfViewerKey,
            controller: _pdfController,
            enableTextSelection: true, // ✅ allow copy & highlight
            canShowScrollHead: true,
            canShowScrollStatus: true,
            onDocumentLoaded: (details) {
              setState(() {
                _totalPages = details.document.pages.count;
              });
            },
            onPageChanged: (details) {
              setState(() {
                _currentPage = details.newPageNumber;
              });
            },
          ),
          // ✅ Page number overlay
          Positioned(
            bottom: 20,
            left: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '$_currentPage / $_totalPages',
                style: const TextStyle(color: Colors.white, fontSize: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
