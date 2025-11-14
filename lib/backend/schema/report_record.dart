import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ReportRecord extends FirestoreRecord {
  ReportRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "re_liID" field.
  DocumentReference? _reLiID;
  DocumentReference? get reLiID => _reLiID;
  bool hasReLiID() => _reLiID != null;

  // "re_trID" field.
  DocumentReference? _reTrID;
  DocumentReference? get reTrID => _reTrID;
  bool hasReTrID() => _reTrID != null;

  // "re_usID" field.
  DocumentReference? _reUsID;
  DocumentReference? get reUsID => _reUsID;
  bool hasReUsID() => _reUsID != null;

  // "re_modifiedBy" field.
  DocumentReference? _reModifiedBy;
  DocumentReference? get reModifiedBy => _reModifiedBy;
  bool hasReModifiedBy() => _reModifiedBy != null;

  // "re_status" field.
  String? _reStatus;
  String get reStatus => _reStatus ?? '';
  bool hasReStatus() => _reStatus != null;

  // "re_remarks" field.
  List<String>? _reRemarks;
  List<String> get reRemarks => _reRemarks ?? const [];
  bool hasReRemarks() => _reRemarks != null;

  // "re_instruction" field.
  String? _reInstruction;
  String get reInstruction => _reInstruction ?? '';
  bool hasReInstruction() => _reInstruction != null;

  // "re_deadline" field.
  DateTime? _reDeadline;
  DateTime? get reDeadline => _reDeadline;
  bool hasReDeadline() => _reDeadline != null;

  // "re_dateSettled" field.
  DateTime? _reDateSettled;
  DateTime? get reDateSettled => _reDateSettled;
  bool hasReDateSettled() => _reDateSettled != null;

  // "re_createdAt" field.
  DateTime? _reCreatedAt;
  DateTime? get reCreatedAt => _reCreatedAt;
  bool hasReCreatedAt() => _reCreatedAt != null;

  // "re_updatedAt" field.
  DateTime? _reUpdatedAt;
  DateTime? get reUpdatedAt => _reUpdatedAt;
  bool hasReUpdatedAt() => _reUpdatedAt != null;

  void _initializeFields() {
    _reLiID = snapshotData['re_liID'] as DocumentReference?;
    _reTrID = snapshotData['re_trID'] as DocumentReference?;
    _reUsID = snapshotData['re_usID'] as DocumentReference?;
    _reModifiedBy = snapshotData['re_modifiedBy'] as DocumentReference?;
    _reStatus = snapshotData['re_status'] as String?;
    _reRemarks = getDataList(snapshotData['re_remarks']);
    _reInstruction = snapshotData['re_instruction'] as String?;
    _reDeadline = snapshotData['re_deadline'] as DateTime?;
    _reDateSettled = snapshotData['re_dateSettled'] as DateTime?;
    _reCreatedAt = snapshotData['re_createdAt'] as DateTime?;
    _reUpdatedAt = snapshotData['re_updatedAt'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('report');

  static Stream<ReportRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ReportRecord.fromSnapshot(s));

  static Future<ReportRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ReportRecord.fromSnapshot(s));

  static ReportRecord fromSnapshot(DocumentSnapshot snapshot) => ReportRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ReportRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ReportRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ReportRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ReportRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createReportRecordData({
  DocumentReference? reLiID,
  DocumentReference? reTrID,
  DocumentReference? reUsID,
  DocumentReference? reModifiedBy,
  String? reStatus,
  String? reInstruction,
  DateTime? reDeadline,
  DateTime? reDateSettled,
  DateTime? reCreatedAt,
  DateTime? reUpdatedAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      're_liID': reLiID,
      're_trID': reTrID,
      're_usID': reUsID,
      're_modifiedBy': reModifiedBy,
      're_status': reStatus,
      're_instruction': reInstruction,
      're_deadline': reDeadline,
      're_dateSettled': reDateSettled,
      're_createdAt': reCreatedAt,
      're_updatedAt': reUpdatedAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class ReportRecordDocumentEquality implements Equality<ReportRecord> {
  const ReportRecordDocumentEquality();

  @override
  bool equals(ReportRecord? e1, ReportRecord? e2) {
    const listEquality = ListEquality();
    return e1?.reLiID == e2?.reLiID &&
        e1?.reTrID == e2?.reTrID &&
        e1?.reUsID == e2?.reUsID &&
        e1?.reModifiedBy == e2?.reModifiedBy &&
        e1?.reStatus == e2?.reStatus &&
        listEquality.equals(e1?.reRemarks, e2?.reRemarks) &&
        e1?.reInstruction == e2?.reInstruction &&
        e1?.reDeadline == e2?.reDeadline &&
        e1?.reDateSettled == e2?.reDateSettled &&
        e1?.reCreatedAt == e2?.reCreatedAt &&
        e1?.reUpdatedAt == e2?.reUpdatedAt;
  }

  @override
  int hash(ReportRecord? e) => const ListEquality().hash([
        e?.reLiID,
        e?.reTrID,
        e?.reUsID,
        e?.reModifiedBy,
        e?.reStatus,
        e?.reRemarks,
        e?.reInstruction,
        e?.reDeadline,
        e?.reDateSettled,
        e?.reCreatedAt,
        e?.reUpdatedAt
      ]);

  @override
  bool isValidKey(Object? o) => o is ReportRecord;
}
