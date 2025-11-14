import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ShelvesRecord extends FirestoreRecord {
  ShelvesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "sh_createdAt" field.
  DateTime? _shCreatedAt;
  DateTime? get shCreatedAt => _shCreatedAt;
  bool hasShCreatedAt() => _shCreatedAt != null;

  // "sh_liID" field.
  DocumentReference? _shLiID;
  DocumentReference? get shLiID => _shLiID;
  bool hasShLiID() => _shLiID != null;

  // "sh_name" field.
  String? _shName;
  String get shName => _shName ?? '';
  bool hasShName() => _shName != null;

  // "sh_qr" field.
  String? _shQr;
  String get shQr => _shQr ?? '';
  bool hasShQr() => _shQr != null;

  // "sh_status" field.
  String? _shStatus;
  String get shStatus => _shStatus ?? '';
  bool hasShStatus() => _shStatus != null;

  void _initializeFields() {
    _shCreatedAt = snapshotData['sh_createdAt'] as DateTime?;
    _shLiID = snapshotData['sh_liID'] as DocumentReference?;
    _shName = snapshotData['sh_name'] as String?;
    _shQr = snapshotData['sh_qr'] as String?;
    _shStatus = snapshotData['sh_status'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('shelves');

  static Stream<ShelvesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ShelvesRecord.fromSnapshot(s));

  static Future<ShelvesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ShelvesRecord.fromSnapshot(s));

  static ShelvesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ShelvesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ShelvesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ShelvesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ShelvesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ShelvesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createShelvesRecordData({
  DateTime? shCreatedAt,
  DocumentReference? shLiID,
  String? shName,
  String? shQr,
  String? shStatus,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'sh_createdAt': shCreatedAt,
      'sh_liID': shLiID,
      'sh_name': shName,
      'sh_qr': shQr,
      'sh_status': shStatus,
    }.withoutNulls,
  );

  return firestoreData;
}

class ShelvesRecordDocumentEquality implements Equality<ShelvesRecord> {
  const ShelvesRecordDocumentEquality();

  @override
  bool equals(ShelvesRecord? e1, ShelvesRecord? e2) {
    return e1?.shCreatedAt == e2?.shCreatedAt &&
        e1?.shLiID == e2?.shLiID &&
        e1?.shName == e2?.shName &&
        e1?.shQr == e2?.shQr &&
        e1?.shStatus == e2?.shStatus;
  }

  @override
  int hash(ShelvesRecord? e) => const ListEquality()
      .hash([e?.shCreatedAt, e?.shLiID, e?.shName, e?.shQr, e?.shStatus]);

  @override
  bool isValidKey(Object? o) => o is ShelvesRecord;
}
