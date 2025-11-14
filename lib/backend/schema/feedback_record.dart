import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FeedbackRecord extends FirestoreRecord {
  FeedbackRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "fe_liID" field.
  DocumentReference? _feLiID;
  DocumentReference? get feLiID => _feLiID;
  bool hasFeLiID() => _feLiID != null;

  // "fe_sender" field.
  DocumentReference? _feSender;
  DocumentReference? get feSender => _feSender;
  bool hasFeSender() => _feSender != null;

  // "fe_modifiedBy" field.
  DocumentReference? _feModifiedBy;
  DocumentReference? get feModifiedBy => _feModifiedBy;
  bool hasFeModifiedBy() => _feModifiedBy != null;

  // "fe_isRead" field.
  bool? _feIsRead;
  bool get feIsRead => _feIsRead ?? false;
  bool hasFeIsRead() => _feIsRead != null;

  // "fe_type" field.
  String? _feType;
  String get feType => _feType ?? '';
  bool hasFeType() => _feType != null;

  // "fe_content" field.
  String? _feContent;
  String get feContent => _feContent ?? '';
  bool hasFeContent() => _feContent != null;

  // "fe_screenshot" field.
  String? _feScreenshot;
  String get feScreenshot => _feScreenshot ?? '';
  bool hasFeScreenshot() => _feScreenshot != null;

  // "fe_status" field.
  String? _feStatus;
  String get feStatus => _feStatus ?? '';
  bool hasFeStatus() => _feStatus != null;

  // "fe_updatedAt" field.
  DateTime? _feUpdatedAt;
  DateTime? get feUpdatedAt => _feUpdatedAt;
  bool hasFeUpdatedAt() => _feUpdatedAt != null;

  // "fe_createdAt" field.
  DateTime? _feCreatedAt;
  DateTime? get feCreatedAt => _feCreatedAt;
  bool hasFeCreatedAt() => _feCreatedAt != null;

  void _initializeFields() {
    _feLiID = snapshotData['fe_liID'] as DocumentReference?;
    _feSender = snapshotData['fe_sender'] as DocumentReference?;
    _feModifiedBy = snapshotData['fe_modifiedBy'] as DocumentReference?;
    _feIsRead = snapshotData['fe_isRead'] as bool?;
    _feType = snapshotData['fe_type'] as String?;
    _feContent = snapshotData['fe_content'] as String?;
    _feScreenshot = snapshotData['fe_screenshot'] as String?;
    _feStatus = snapshotData['fe_status'] as String?;
    _feUpdatedAt = snapshotData['fe_updatedAt'] as DateTime?;
    _feCreatedAt = snapshotData['fe_createdAt'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('feedback');

  static Stream<FeedbackRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => FeedbackRecord.fromSnapshot(s));

  static Future<FeedbackRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => FeedbackRecord.fromSnapshot(s));

  static FeedbackRecord fromSnapshot(DocumentSnapshot snapshot) =>
      FeedbackRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static FeedbackRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      FeedbackRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'FeedbackRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is FeedbackRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createFeedbackRecordData({
  DocumentReference? feLiID,
  DocumentReference? feSender,
  DocumentReference? feModifiedBy,
  bool? feIsRead,
  String? feType,
  String? feContent,
  String? feScreenshot,
  String? feStatus,
  DateTime? feUpdatedAt,
  DateTime? feCreatedAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'fe_liID': feLiID,
      'fe_sender': feSender,
      'fe_modifiedBy': feModifiedBy,
      'fe_isRead': feIsRead,
      'fe_type': feType,
      'fe_content': feContent,
      'fe_screenshot': feScreenshot,
      'fe_status': feStatus,
      'fe_updatedAt': feUpdatedAt,
      'fe_createdAt': feCreatedAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class FeedbackRecordDocumentEquality implements Equality<FeedbackRecord> {
  const FeedbackRecordDocumentEquality();

  @override
  bool equals(FeedbackRecord? e1, FeedbackRecord? e2) {
    return e1?.feLiID == e2?.feLiID &&
        e1?.feSender == e2?.feSender &&
        e1?.feModifiedBy == e2?.feModifiedBy &&
        e1?.feIsRead == e2?.feIsRead &&
        e1?.feType == e2?.feType &&
        e1?.feContent == e2?.feContent &&
        e1?.feScreenshot == e2?.feScreenshot &&
        e1?.feStatus == e2?.feStatus &&
        e1?.feUpdatedAt == e2?.feUpdatedAt &&
        e1?.feCreatedAt == e2?.feCreatedAt;
  }

  @override
  int hash(FeedbackRecord? e) => const ListEquality().hash([
        e?.feLiID,
        e?.feSender,
        e?.feModifiedBy,
        e?.feIsRead,
        e?.feType,
        e?.feContent,
        e?.feScreenshot,
        e?.feStatus,
        e?.feUpdatedAt,
        e?.feCreatedAt
      ]);

  @override
  bool isValidKey(Object? o) => o is FeedbackRecord;
}
