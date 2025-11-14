import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ScannerRecord extends FirestoreRecord {
  ScannerRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "sc_liID" field.
  DocumentReference? _scLiID;
  DocumentReference? get scLiID => _scLiID;
  bool hasScLiID() => _scLiID != null;

  // "sc_usID" field.
  DocumentReference? _scUsID;
  DocumentReference? get scUsID => _scUsID;
  bool hasScUsID() => _scUsID != null;

  // "sc_code" field.
  String? _scCode;
  String get scCode => _scCode ?? '';
  bool hasScCode() => _scCode != null;

  // "sc_createdAt" field.
  DateTime? _scCreatedAt;
  DateTime? get scCreatedAt => _scCreatedAt;
  bool hasScCreatedAt() => _scCreatedAt != null;

  // "sc_id" field.
  String? _scId;
  String get scId => _scId ?? '';
  bool hasScId() => _scId != null;

  void _initializeFields() {
    _scLiID = snapshotData['sc_liID'] as DocumentReference?;
    _scUsID = snapshotData['sc_usID'] as DocumentReference?;
    _scCode = snapshotData['sc_code'] as String?;
    _scCreatedAt = snapshotData['sc_createdAt'] as DateTime?;
    _scId = snapshotData['sc_id'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('scanner');

  static Stream<ScannerRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ScannerRecord.fromSnapshot(s));

  static Future<ScannerRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ScannerRecord.fromSnapshot(s));

  static ScannerRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ScannerRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ScannerRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ScannerRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ScannerRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ScannerRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createScannerRecordData({
  DocumentReference? scLiID,
  DocumentReference? scUsID,
  String? scCode,
  DateTime? scCreatedAt,
  String? scId,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'sc_liID': scLiID,
      'sc_usID': scUsID,
      'sc_code': scCode,
      'sc_createdAt': scCreatedAt,
      'sc_id': scId,
    }.withoutNulls,
  );

  return firestoreData;
}

class ScannerRecordDocumentEquality implements Equality<ScannerRecord> {
  const ScannerRecordDocumentEquality();

  @override
  bool equals(ScannerRecord? e1, ScannerRecord? e2) {
    return e1?.scLiID == e2?.scLiID &&
        e1?.scUsID == e2?.scUsID &&
        e1?.scCode == e2?.scCode &&
        e1?.scCreatedAt == e2?.scCreatedAt &&
        e1?.scId == e2?.scId;
  }

  @override
  int hash(ScannerRecord? e) => const ListEquality()
      .hash([e?.scLiID, e?.scUsID, e?.scCode, e?.scCreatedAt, e?.scId]);

  @override
  bool isValidKey(Object? o) => o is ScannerRecord;
}
