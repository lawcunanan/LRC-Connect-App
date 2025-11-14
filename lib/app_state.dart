import 'package:flutter/material.dart';
import 'flutter_flow/request_manager.dart';
import '/backend/backend.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _AppColor = _colorFromIntValue(prefs.getInt('ff_AppColor')) ?? _AppColor;
    });
    _safeInit(() {
      _scannerCode = prefs.getBool('ff_scannerCode') ?? _scannerCode;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  bool _Notif = false;
  bool get Notif => _Notif;
  set Notif(bool value) {
    _Notif = value;
  }

  Color _AppColor = Color(4279656718);
  Color get AppColor => _AppColor;
  set AppColor(Color value) {
    _AppColor = value;
    prefs.setInt('ff_AppColor', value.value);
  }

  List<dynamic> _faqReading = [
    jsonDecode(
        '{\"title\":\"Summarize Text\",\"sub\":\"Provide a short summary of the current material or chapter.\"}'),
    jsonDecode(
        '{\"title\":\"Explain a Word or Phrase\",\"sub\":\"Define or explain the meaning of a specific word or sentence.\"}'),
    jsonDecode(
        '{\"title\":\"Answer a Question\",\"sub\":\"Respond to a question based on the reading content.\"}'),
    jsonDecode(
        '{\"title\":\"Simplify Paragraph\",\"sub\":\"Rewrite or simplify a complex paragraph in easier terms.\"}'),
    jsonDecode(
        '{\"title\":\"Highlight Key Points\",\"sub\":\"Show the main ideas or important concepts from the text.\"}'),
    jsonDecode(
        '{\"title\":\"Show Related Picture\",\"sub\":\"Display the image related to the current reading material.\"}'),
    jsonDecode(
        '{\"title\":\"Author Information\",\"sub\":\"Tell me who wrote this material.\"}'),
    jsonDecode(
        '{\"title\":\"Quote from the Text\",\"sub\":\"Show an important or meaningful quote from this material.\"}'),
    jsonDecode(
        '{\"title\":\"Reading Summary with Picture\",\"sub\":\"Summarize the content and include related images if available.\"}'),
    jsonDecode(
        '{\"title\":\"Check Material Source\",\"sub\":\"Display details about where this content came from.\"}')
  ];
  List<dynamic> get faqReading => _faqReading;
  set faqReading(List<dynamic> value) {
    _faqReading = value;
  }

  void addToFaqReading(dynamic value) {
    faqReading.add(value);
  }

  void removeFromFaqReading(dynamic value) {
    faqReading.remove(value);
  }

  void removeAtIndexFromFaqReading(int index) {
    faqReading.removeAt(index);
  }

  void updateFaqReadingAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    faqReading[index] = updateFn(_faqReading[index]);
  }

  void insertAtIndexInFaqReading(int index, dynamic value) {
    faqReading.insert(index, value);
  }

  List<dynamic> _faqDetails = [
    jsonDecode(
        '{\"title\":\"Resource Full Details\",\"sub\":\"Show me complete information about this resource.\"}'),
    jsonDecode(
        '{\"title\":\"Borrowing Policy\",\"sub\":\"What’s my borrowing limit as a student or faculty?\"}'),
    jsonDecode(
        '{\"title\":\"Library Hours\",\"sub\":\"What time does the library open and close?\"}'),
    jsonDecode(
        '{\"title\":\"About Reservation Steps\",\"sub\":\"How do I reserve materials, computers, or rooms?\"}'),
    jsonDecode(
        '{\"title\":\"Generate Bibliography\",\"sub\":\"Create citations for a specific material in APA, MLA, etc.\"}'),
    jsonDecode(
        '{\"title\":\"Supported Bibliography Formats\",\"sub\":\"List all citation styles Butch AI can generate.\"}'),
    jsonDecode(
        '{\"title\":\"Sample Bibliography\",\"sub\":\"Show example citations for this material title.\"}'),
    jsonDecode(
        '{\"title\":\"Resource QR and Barcode\",\"sub\":\"Generate QR and barcodes for this resource.\"}'),
    jsonDecode(
        '{\"title\":\"Cover Picture\",\"sub\":\"Display the cover picture of this resource.\"}')
  ];
  List<dynamic> get faqDetails => _faqDetails;
  set faqDetails(List<dynamic> value) {
    _faqDetails = value;
  }

  void addToFaqDetails(dynamic value) {
    faqDetails.add(value);
  }

  void removeFromFaqDetails(dynamic value) {
    faqDetails.remove(value);
  }

  void removeAtIndexFromFaqDetails(int index) {
    faqDetails.removeAt(index);
  }

  void updateFaqDetailsAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    faqDetails[index] = updateFn(_faqDetails[index]);
  }

  void insertAtIndexInFaqDetails(int index, dynamic value) {
    faqDetails.insert(index, value);
  }

  DocumentReference? _liReference =
      FirebaseFirestore.instance.doc('/library/null');
  DocumentReference? get liReference => _liReference;
  set liReference(DocumentReference? value) {
    _liReference = value;
  }

  String _usType = 'Student';
  String get usType => _usType;
  set usType(String value) {
    _usType = value;
  }

  String _usLevel = 'USR-6';
  String get usLevel => _usLevel;
  set usLevel(String value) {
    _usLevel = value;
  }

  bool _hasInserted = false;
  bool get hasInserted => _hasInserted;
  set hasInserted(bool value) {
    _hasInserted = value;
  }

  bool _scannerCode = false;
  bool get scannerCode => _scannerCode;
  set scannerCode(bool value) {
    _scannerCode = value;
    prefs.setBool('ff_scannerCode', value);
  }

  String _ipV4 = 'NA';
  String get ipV4 => _ipV4;
  set ipV4(String value) {
    _ipV4 = value;
  }

  String _deviceInfo = 'NA';
  String get deviceInfo => _deviceInfo;
  set deviceInfo(String value) {
    _deviceInfo = value;
  }

  String _pinLatLng = '';
  String get pinLatLng => _pinLatLng;
  set pinLatLng(String value) {
    _pinLatLng = value;
  }

  final _materialCacheManager = StreamRequestManager<List<MaterialRecord>>();
  Stream<List<MaterialRecord>> materialCache({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Stream<List<MaterialRecord>> Function() requestFn,
  }) =>
      _materialCacheManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearMaterialCacheCache() => _materialCacheManager.clear();
  void clearMaterialCacheCacheKey(String? uniqueKey) =>
      _materialCacheManager.clearRequest(uniqueKey);

  final _countMaterialManager = FutureRequestManager<int>();
  Future<int> countMaterial({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<int> Function() requestFn,
  }) =>
      _countMaterialManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearCountMaterialCache() => _countMaterialManager.clear();
  void clearCountMaterialCacheKey(String? uniqueKey) =>
      _countMaterialManager.clearRequest(uniqueKey);
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}

Color? _colorFromIntValue(int? val) {
  if (val == null) {
    return null;
  }
  return Color(val);
}
