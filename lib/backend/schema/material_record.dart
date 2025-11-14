import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MaterialRecord extends FirestoreRecord {
  MaterialRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "ma_caID" field.
  DocumentReference? _maCaID;
  DocumentReference? get maCaID => _maCaID;
  bool hasMaCaID() => _maCaID != null;

  // "ma_createdAt" field.
  DateTime? _maCreatedAt;
  DateTime? get maCreatedAt => _maCreatedAt;
  bool hasMaCreatedAt() => _maCreatedAt != null;

  // "ma_liID" field.
  DocumentReference? _maLiID;
  DocumentReference? get maLiID => _maLiID;
  bool hasMaLiID() => _maLiID != null;

  // "ma_mtID" field.
  DocumentReference? _maMtID;
  DocumentReference? get maMtID => _maMtID;
  bool hasMaMtID() => _maMtID != null;

  // "ma_qr" field.
  String? _maQr;
  String get maQr => _maQr ?? '';
  bool hasMaQr() => _maQr != null;

  // "ma_shID" field.
  DocumentReference? _maShID;
  DocumentReference? get maShID => _maShID;
  bool hasMaShID() => _maShID != null;

  // "ma_status" field.
  String? _maStatus;
  String get maStatus => _maStatus ?? '';
  bool hasMaStatus() => _maStatus != null;

  // "ma_title" field.
  String? _maTitle;
  String get maTitle => _maTitle ?? '';
  bool hasMaTitle() => _maTitle != null;

  // "ma_author" field.
  String? _maAuthor;
  String get maAuthor => _maAuthor ?? '';
  bool hasMaAuthor() => _maAuthor != null;

  // "ma_publication" field.
  String? _maPublication;
  String get maPublication => _maPublication ?? '';
  bool hasMaPublication() => _maPublication != null;

  // "ma_publisher" field.
  String? _maPublisher;
  String get maPublisher => _maPublisher ?? '';
  bool hasMaPublisher() => _maPublisher != null;

  // "ma_copyright" field.
  DateTime? _maCopyright;
  DateTime? get maCopyright => _maCopyright;
  bool hasMaCopyright() => _maCopyright != null;

  // "ma_pages" field.
  String? _maPages;
  String get maPages => _maPages ?? '';
  bool hasMaPages() => _maPages != null;

  // "ma_isbn" field.
  String? _maIsbn;
  String get maIsbn => _maIsbn ?? '';
  bool hasMaIsbn() => _maIsbn != null;

  // "ma_language" field.
  String? _maLanguage;
  String get maLanguage => _maLanguage ?? '';
  bool hasMaLanguage() => _maLanguage != null;

  // "ma_description" field.
  String? _maDescription;
  String get maDescription => _maDescription ?? '';
  bool hasMaDescription() => _maDescription != null;

  // "ma_libraryCall" field.
  String? _maLibraryCall;
  String get maLibraryCall => _maLibraryCall ?? '';
  bool hasMaLibraryCall() => _maLibraryCall != null;

  // "ma_fields" field.
  List<MtFieldsStruct>? _maFields;
  List<MtFieldsStruct> get maFields => _maFields ?? const [];
  bool hasMaFields() => _maFields != null;

  // "ma_subjects" field.
  List<String>? _maSubjects;
  List<String> get maSubjects => _maSubjects ?? const [];
  bool hasMaSubjects() => _maSubjects != null;

  // "ma_holdings" field.
  List<MaHoldingsStruct>? _maHoldings;
  List<MaHoldingsStruct> get maHoldings => _maHoldings ?? const [];
  bool hasMaHoldings() => _maHoldings != null;

  // "ma_coverURL" field.
  String? _maCoverURL;
  String get maCoverURL => _maCoverURL ?? '';
  bool hasMaCoverURL() => _maCoverURL != null;

  // "ma_coverQty" field.
  int? _maCoverQty;
  int get maCoverQty => _maCoverQty ?? 0;
  bool hasMaCoverQty() => _maCoverQty != null;

  // "ma_softURL" field.
  String? _maSoftURL;
  String get maSoftURL => _maSoftURL ?? '';
  bool hasMaSoftURL() => _maSoftURL != null;

  // "ma_softQty" field.
  int? _maSoftQty;
  int get maSoftQty => _maSoftQty ?? 0;
  bool hasMaSoftQty() => _maSoftQty != null;

  // "ma_audioURL" field.
  String? _maAudioURL;
  String get maAudioURL => _maAudioURL ?? '';
  bool hasMaAudioURL() => _maAudioURL != null;

  // "ma_audioQty" field.
  int? _maAudioQty;
  int get maAudioQty => _maAudioQty ?? 0;
  bool hasMaAudioQty() => _maAudioQty != null;

  // "ma_size" field.
  String? _maSize;
  String get maSize => _maSize ?? '';
  bool hasMaSize() => _maSize != null;

  // "ma_updatedAt" field.
  DateTime? _maUpdatedAt;
  DateTime? get maUpdatedAt => _maUpdatedAt;
  bool hasMaUpdatedAt() => _maUpdatedAt != null;

  // "ma_acquisitionType" field.
  String? _maAcquisitionType;
  String get maAcquisitionType => _maAcquisitionType ?? '';
  bool hasMaAcquisitionType() => _maAcquisitionType != null;

  // "ma_pricePerItem" field.
  double? _maPricePerItem;
  double get maPricePerItem => _maPricePerItem ?? 0.0;
  bool hasMaPricePerItem() => _maPricePerItem != null;

  // "ma_doID" field.
  DocumentReference? _maDoID;
  DocumentReference? get maDoID => _maDoID;
  bool hasMaDoID() => _maDoID != null;

  void _initializeFields() {
    _maCaID = snapshotData['ma_caID'] as DocumentReference?;
    _maCreatedAt = snapshotData['ma_createdAt'] as DateTime?;
    _maLiID = snapshotData['ma_liID'] as DocumentReference?;
    _maMtID = snapshotData['ma_mtID'] as DocumentReference?;
    _maQr = snapshotData['ma_qr'] as String?;
    _maShID = snapshotData['ma_shID'] as DocumentReference?;
    _maStatus = snapshotData['ma_status'] as String?;
    _maTitle = snapshotData['ma_title'] as String?;
    _maAuthor = snapshotData['ma_author'] as String?;
    _maPublication = snapshotData['ma_publication'] as String?;
    _maPublisher = snapshotData['ma_publisher'] as String?;
    _maCopyright = snapshotData['ma_copyright'] as DateTime?;
    _maPages = snapshotData['ma_pages'] as String?;
    _maIsbn = snapshotData['ma_isbn'] as String?;
    _maLanguage = snapshotData['ma_language'] as String?;
    _maDescription = snapshotData['ma_description'] as String?;
    _maLibraryCall = snapshotData['ma_libraryCall'] as String?;
    _maFields = getStructList(
      snapshotData['ma_fields'],
      MtFieldsStruct.fromMap,
    );
    _maSubjects = getDataList(snapshotData['ma_subjects']);
    _maHoldings = getStructList(
      snapshotData['ma_holdings'],
      MaHoldingsStruct.fromMap,
    );
    _maCoverURL = snapshotData['ma_coverURL'] as String?;
    _maCoverQty = castToType<int>(snapshotData['ma_coverQty']);
    _maSoftURL = snapshotData['ma_softURL'] as String?;
    _maSoftQty = castToType<int>(snapshotData['ma_softQty']);
    _maAudioURL = snapshotData['ma_audioURL'] as String?;
    _maAudioQty = castToType<int>(snapshotData['ma_audioQty']);
    _maSize = snapshotData['ma_size'] as String?;
    _maUpdatedAt = snapshotData['ma_updatedAt'] as DateTime?;
    _maAcquisitionType = snapshotData['ma_acquisitionType'] as String?;
    _maPricePerItem = castToType<double>(snapshotData['ma_pricePerItem']);
    _maDoID = snapshotData['ma_doID'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('material');

  static Stream<MaterialRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MaterialRecord.fromSnapshot(s));

  static Future<MaterialRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MaterialRecord.fromSnapshot(s));

  static MaterialRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MaterialRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MaterialRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MaterialRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MaterialRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MaterialRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMaterialRecordData({
  DocumentReference? maCaID,
  DateTime? maCreatedAt,
  DocumentReference? maLiID,
  DocumentReference? maMtID,
  String? maQr,
  DocumentReference? maShID,
  String? maStatus,
  String? maTitle,
  String? maAuthor,
  String? maPublication,
  String? maPublisher,
  DateTime? maCopyright,
  String? maPages,
  String? maIsbn,
  String? maLanguage,
  String? maDescription,
  String? maLibraryCall,
  String? maCoverURL,
  int? maCoverQty,
  String? maSoftURL,
  int? maSoftQty,
  String? maAudioURL,
  int? maAudioQty,
  String? maSize,
  DateTime? maUpdatedAt,
  String? maAcquisitionType,
  double? maPricePerItem,
  DocumentReference? maDoID,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'ma_caID': maCaID,
      'ma_createdAt': maCreatedAt,
      'ma_liID': maLiID,
      'ma_mtID': maMtID,
      'ma_qr': maQr,
      'ma_shID': maShID,
      'ma_status': maStatus,
      'ma_title': maTitle,
      'ma_author': maAuthor,
      'ma_publication': maPublication,
      'ma_publisher': maPublisher,
      'ma_copyright': maCopyright,
      'ma_pages': maPages,
      'ma_isbn': maIsbn,
      'ma_language': maLanguage,
      'ma_description': maDescription,
      'ma_libraryCall': maLibraryCall,
      'ma_coverURL': maCoverURL,
      'ma_coverQty': maCoverQty,
      'ma_softURL': maSoftURL,
      'ma_softQty': maSoftQty,
      'ma_audioURL': maAudioURL,
      'ma_audioQty': maAudioQty,
      'ma_size': maSize,
      'ma_updatedAt': maUpdatedAt,
      'ma_acquisitionType': maAcquisitionType,
      'ma_pricePerItem': maPricePerItem,
      'ma_doID': maDoID,
    }.withoutNulls,
  );

  return firestoreData;
}

class MaterialRecordDocumentEquality implements Equality<MaterialRecord> {
  const MaterialRecordDocumentEquality();

  @override
  bool equals(MaterialRecord? e1, MaterialRecord? e2) {
    const listEquality = ListEquality();
    return e1?.maCaID == e2?.maCaID &&
        e1?.maCreatedAt == e2?.maCreatedAt &&
        e1?.maLiID == e2?.maLiID &&
        e1?.maMtID == e2?.maMtID &&
        e1?.maQr == e2?.maQr &&
        e1?.maShID == e2?.maShID &&
        e1?.maStatus == e2?.maStatus &&
        e1?.maTitle == e2?.maTitle &&
        e1?.maAuthor == e2?.maAuthor &&
        e1?.maPublication == e2?.maPublication &&
        e1?.maPublisher == e2?.maPublisher &&
        e1?.maCopyright == e2?.maCopyright &&
        e1?.maPages == e2?.maPages &&
        e1?.maIsbn == e2?.maIsbn &&
        e1?.maLanguage == e2?.maLanguage &&
        e1?.maDescription == e2?.maDescription &&
        e1?.maLibraryCall == e2?.maLibraryCall &&
        listEquality.equals(e1?.maFields, e2?.maFields) &&
        listEquality.equals(e1?.maSubjects, e2?.maSubjects) &&
        listEquality.equals(e1?.maHoldings, e2?.maHoldings) &&
        e1?.maCoverURL == e2?.maCoverURL &&
        e1?.maCoverQty == e2?.maCoverQty &&
        e1?.maSoftURL == e2?.maSoftURL &&
        e1?.maSoftQty == e2?.maSoftQty &&
        e1?.maAudioURL == e2?.maAudioURL &&
        e1?.maAudioQty == e2?.maAudioQty &&
        e1?.maSize == e2?.maSize &&
        e1?.maUpdatedAt == e2?.maUpdatedAt &&
        e1?.maAcquisitionType == e2?.maAcquisitionType &&
        e1?.maPricePerItem == e2?.maPricePerItem &&
        e1?.maDoID == e2?.maDoID;
  }

  @override
  int hash(MaterialRecord? e) => const ListEquality().hash([
        e?.maCaID,
        e?.maCreatedAt,
        e?.maLiID,
        e?.maMtID,
        e?.maQr,
        e?.maShID,
        e?.maStatus,
        e?.maTitle,
        e?.maAuthor,
        e?.maPublication,
        e?.maPublisher,
        e?.maCopyright,
        e?.maPages,
        e?.maIsbn,
        e?.maLanguage,
        e?.maDescription,
        e?.maLibraryCall,
        e?.maFields,
        e?.maSubjects,
        e?.maHoldings,
        e?.maCoverURL,
        e?.maCoverQty,
        e?.maSoftURL,
        e?.maSoftQty,
        e?.maAudioURL,
        e?.maAudioQty,
        e?.maSize,
        e?.maUpdatedAt,
        e?.maAcquisitionType,
        e?.maPricePerItem,
        e?.maDoID
      ]);

  @override
  bool isValidKey(Object? o) => o is MaterialRecord;
}
