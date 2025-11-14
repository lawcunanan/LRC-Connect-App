import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CategoryRecord extends FirestoreRecord {
  CategoryRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "ca_createdAt" field.
  DateTime? _caCreatedAt;
  DateTime? get caCreatedAt => _caCreatedAt;
  bool hasCaCreatedAt() => _caCreatedAt != null;

  // "ca_liID" field.
  DocumentReference? _caLiID;
  DocumentReference? get caLiID => _caLiID;
  bool hasCaLiID() => _caLiID != null;

  // "ca_name" field.
  String? _caName;
  String get caName => _caName ?? '';
  bool hasCaName() => _caName != null;

  // "ca_status" field.
  String? _caStatus;
  String get caStatus => _caStatus ?? '';
  bool hasCaStatus() => _caStatus != null;

  void _initializeFields() {
    _caCreatedAt = snapshotData['ca_createdAt'] as DateTime?;
    _caLiID = snapshotData['ca_liID'] as DocumentReference?;
    _caName = snapshotData['ca_name'] as String?;
    _caStatus = snapshotData['ca_status'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('category');

  static Stream<CategoryRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CategoryRecord.fromSnapshot(s));

  static Future<CategoryRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CategoryRecord.fromSnapshot(s));

  static CategoryRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CategoryRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CategoryRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CategoryRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CategoryRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CategoryRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCategoryRecordData({
  DateTime? caCreatedAt,
  DocumentReference? caLiID,
  String? caName,
  String? caStatus,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'ca_createdAt': caCreatedAt,
      'ca_liID': caLiID,
      'ca_name': caName,
      'ca_status': caStatus,
    }.withoutNulls,
  );

  return firestoreData;
}

class CategoryRecordDocumentEquality implements Equality<CategoryRecord> {
  const CategoryRecordDocumentEquality();

  @override
  bool equals(CategoryRecord? e1, CategoryRecord? e2) {
    return e1?.caCreatedAt == e2?.caCreatedAt &&
        e1?.caLiID == e2?.caLiID &&
        e1?.caName == e2?.caName &&
        e1?.caStatus == e2?.caStatus;
  }

  @override
  int hash(CategoryRecord? e) => const ListEquality()
      .hash([e?.caCreatedAt, e?.caLiID, e?.caName, e?.caStatus]);

  @override
  bool isValidKey(Object? o) => o is CategoryRecord;
}
