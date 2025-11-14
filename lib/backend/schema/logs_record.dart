import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LogsRecord extends FirestoreRecord {
  LogsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "lo_liID" field.
  DocumentReference? _loLiID;
  DocumentReference? get loLiID => _loLiID;
  bool hasLoLiID() => _loLiID != null;

  // "lo_usID" field.
  DocumentReference? _loUsID;
  DocumentReference? get loUsID => _loUsID;
  bool hasLoUsID() => _loUsID != null;

  // "lo_type" field.
  String? _loType;
  String get loType => _loType ?? '';
  bool hasLoType() => _loType != null;

  // "lo_timeIn" field.
  DateTime? _loTimeIn;
  DateTime? get loTimeIn => _loTimeIn;
  bool hasLoTimeIn() => _loTimeIn != null;

  // "lo_timeOut" field.
  DateTime? _loTimeOut;
  DateTime? get loTimeOut => _loTimeOut;
  bool hasLoTimeOut() => _loTimeOut != null;

  // "lo_status" field.
  String? _loStatus;
  String get loStatus => _loStatus ?? '';
  bool hasLoStatus() => _loStatus != null;

  // "lo_createdAt" field.
  DateTime? _loCreatedAt;
  DateTime? get loCreatedAt => _loCreatedAt;
  bool hasLoCreatedAt() => _loCreatedAt != null;

  void _initializeFields() {
    _loLiID = snapshotData['lo_liID'] as DocumentReference?;
    _loUsID = snapshotData['lo_usID'] as DocumentReference?;
    _loType = snapshotData['lo_type'] as String?;
    _loTimeIn = snapshotData['lo_timeIn'] as DateTime?;
    _loTimeOut = snapshotData['lo_timeOut'] as DateTime?;
    _loStatus = snapshotData['lo_status'] as String?;
    _loCreatedAt = snapshotData['lo_createdAt'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('logs');

  static Stream<LogsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => LogsRecord.fromSnapshot(s));

  static Future<LogsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => LogsRecord.fromSnapshot(s));

  static LogsRecord fromSnapshot(DocumentSnapshot snapshot) => LogsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static LogsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      LogsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'LogsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is LogsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createLogsRecordData({
  DocumentReference? loLiID,
  DocumentReference? loUsID,
  String? loType,
  DateTime? loTimeIn,
  DateTime? loTimeOut,
  String? loStatus,
  DateTime? loCreatedAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'lo_liID': loLiID,
      'lo_usID': loUsID,
      'lo_type': loType,
      'lo_timeIn': loTimeIn,
      'lo_timeOut': loTimeOut,
      'lo_status': loStatus,
      'lo_createdAt': loCreatedAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class LogsRecordDocumentEquality implements Equality<LogsRecord> {
  const LogsRecordDocumentEquality();

  @override
  bool equals(LogsRecord? e1, LogsRecord? e2) {
    return e1?.loLiID == e2?.loLiID &&
        e1?.loUsID == e2?.loUsID &&
        e1?.loType == e2?.loType &&
        e1?.loTimeIn == e2?.loTimeIn &&
        e1?.loTimeOut == e2?.loTimeOut &&
        e1?.loStatus == e2?.loStatus &&
        e1?.loCreatedAt == e2?.loCreatedAt;
  }

  @override
  int hash(LogsRecord? e) => const ListEquality().hash([
        e?.loLiID,
        e?.loUsID,
        e?.loType,
        e?.loTimeIn,
        e?.loTimeOut,
        e?.loStatus,
        e?.loCreatedAt
      ]);

  @override
  bool isValidKey(Object? o) => o is LogsRecord;
}
