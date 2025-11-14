import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FaqsRecord extends FirestoreRecord {
  FaqsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "fa_liID" field.
  DocumentReference? _faLiID;
  DocumentReference? get faLiID => _faLiID;
  bool hasFaLiID() => _faLiID != null;

  // "fa_modifiedBy" field.
  DocumentReference? _faModifiedBy;
  DocumentReference? get faModifiedBy => _faModifiedBy;
  bool hasFaModifiedBy() => _faModifiedBy != null;

  // "fa_status" field.
  String? _faStatus;
  String get faStatus => _faStatus ?? '';
  bool hasFaStatus() => _faStatus != null;

  // "fa_question" field.
  String? _faQuestion;
  String get faQuestion => _faQuestion ?? '';
  bool hasFaQuestion() => _faQuestion != null;

  // "fa_answer" field.
  String? _faAnswer;
  String get faAnswer => _faAnswer ?? '';
  bool hasFaAnswer() => _faAnswer != null;

  // "fa_createdAt" field.
  DateTime? _faCreatedAt;
  DateTime? get faCreatedAt => _faCreatedAt;
  bool hasFaCreatedAt() => _faCreatedAt != null;

  void _initializeFields() {
    _faLiID = snapshotData['fa_liID'] as DocumentReference?;
    _faModifiedBy = snapshotData['fa_modifiedBy'] as DocumentReference?;
    _faStatus = snapshotData['fa_status'] as String?;
    _faQuestion = snapshotData['fa_question'] as String?;
    _faAnswer = snapshotData['fa_answer'] as String?;
    _faCreatedAt = snapshotData['fa_createdAt'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('faqs');

  static Stream<FaqsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => FaqsRecord.fromSnapshot(s));

  static Future<FaqsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => FaqsRecord.fromSnapshot(s));

  static FaqsRecord fromSnapshot(DocumentSnapshot snapshot) => FaqsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static FaqsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      FaqsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'FaqsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is FaqsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createFaqsRecordData({
  DocumentReference? faLiID,
  DocumentReference? faModifiedBy,
  String? faStatus,
  String? faQuestion,
  String? faAnswer,
  DateTime? faCreatedAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'fa_liID': faLiID,
      'fa_modifiedBy': faModifiedBy,
      'fa_status': faStatus,
      'fa_question': faQuestion,
      'fa_answer': faAnswer,
      'fa_createdAt': faCreatedAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class FaqsRecordDocumentEquality implements Equality<FaqsRecord> {
  const FaqsRecordDocumentEquality();

  @override
  bool equals(FaqsRecord? e1, FaqsRecord? e2) {
    return e1?.faLiID == e2?.faLiID &&
        e1?.faModifiedBy == e2?.faModifiedBy &&
        e1?.faStatus == e2?.faStatus &&
        e1?.faQuestion == e2?.faQuestion &&
        e1?.faAnswer == e2?.faAnswer &&
        e1?.faCreatedAt == e2?.faCreatedAt;
  }

  @override
  int hash(FaqsRecord? e) => const ListEquality().hash([
        e?.faLiID,
        e?.faModifiedBy,
        e?.faStatus,
        e?.faQuestion,
        e?.faAnswer,
        e?.faCreatedAt
      ]);

  @override
  bool isValidKey(Object? o) => o is FaqsRecord;
}
