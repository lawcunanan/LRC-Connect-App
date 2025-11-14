import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DonorsRecord extends FirestoreRecord {
  DonorsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "do_liID" field.
  DocumentReference? _doLiID;
  DocumentReference? get doLiID => _doLiID;
  bool hasDoLiID() => _doLiID != null;

  // "do_status" field.
  String? _doStatus;
  String get doStatus => _doStatus ?? '';
  bool hasDoStatus() => _doStatus != null;

  // "do_name" field.
  String? _doName;
  String get doName => _doName ?? '';
  bool hasDoName() => _doName != null;

  // "do_createdAt" field.
  String? _doCreatedAt;
  String get doCreatedAt => _doCreatedAt ?? '';
  bool hasDoCreatedAt() => _doCreatedAt != null;

  void _initializeFields() {
    _doLiID = snapshotData['do_liID'] as DocumentReference?;
    _doStatus = snapshotData['do_status'] as String?;
    _doName = snapshotData['do_name'] as String?;
    _doCreatedAt = snapshotData['do_createdAt'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('donors');

  static Stream<DonorsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DonorsRecord.fromSnapshot(s));

  static Future<DonorsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DonorsRecord.fromSnapshot(s));

  static DonorsRecord fromSnapshot(DocumentSnapshot snapshot) => DonorsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DonorsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DonorsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DonorsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DonorsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createDonorsRecordData({
  DocumentReference? doLiID,
  String? doStatus,
  String? doName,
  String? doCreatedAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'do_liID': doLiID,
      'do_status': doStatus,
      'do_name': doName,
      'do_createdAt': doCreatedAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class DonorsRecordDocumentEquality implements Equality<DonorsRecord> {
  const DonorsRecordDocumentEquality();

  @override
  bool equals(DonorsRecord? e1, DonorsRecord? e2) {
    return e1?.doLiID == e2?.doLiID &&
        e1?.doStatus == e2?.doStatus &&
        e1?.doName == e2?.doName &&
        e1?.doCreatedAt == e2?.doCreatedAt;
  }

  @override
  int hash(DonorsRecord? e) => const ListEquality()
      .hash([e?.doLiID, e?.doStatus, e?.doName, e?.doCreatedAt]);

  @override
  bool isValidKey(Object? o) => o is DonorsRecord;
}
