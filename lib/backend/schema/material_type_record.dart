import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MaterialTypeRecord extends FirestoreRecord {
  MaterialTypeRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "mt_createdAt" field.
  DateTime? _mtCreatedAt;
  DateTime? get mtCreatedAt => _mtCreatedAt;
  bool hasMtCreatedAt() => _mtCreatedAt != null;

  // "mt_liID" field.
  DocumentReference? _mtLiID;
  DocumentReference? get mtLiID => _mtLiID;
  bool hasMtLiID() => _mtLiID != null;

  // "mt_name" field.
  String? _mtName;
  String get mtName => _mtName ?? '';
  bool hasMtName() => _mtName != null;

  // "mt_status" field.
  String? _mtStatus;
  String get mtStatus => _mtStatus ?? '';
  bool hasMtStatus() => _mtStatus != null;

  // "mt_section" field.
  List<MtSectionStruct>? _mtSection;
  List<MtSectionStruct> get mtSection => _mtSection ?? const [];
  bool hasMtSection() => _mtSection != null;

  void _initializeFields() {
    _mtCreatedAt = snapshotData['mt_createdAt'] as DateTime?;
    _mtLiID = snapshotData['mt_liID'] as DocumentReference?;
    _mtName = snapshotData['mt_name'] as String?;
    _mtStatus = snapshotData['mt_status'] as String?;
    _mtSection = getStructList(
      snapshotData['mt_section'],
      MtSectionStruct.fromMap,
    );
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('materialType');

  static Stream<MaterialTypeRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MaterialTypeRecord.fromSnapshot(s));

  static Future<MaterialTypeRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MaterialTypeRecord.fromSnapshot(s));

  static MaterialTypeRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MaterialTypeRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MaterialTypeRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MaterialTypeRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MaterialTypeRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MaterialTypeRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMaterialTypeRecordData({
  DateTime? mtCreatedAt,
  DocumentReference? mtLiID,
  String? mtName,
  String? mtStatus,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'mt_createdAt': mtCreatedAt,
      'mt_liID': mtLiID,
      'mt_name': mtName,
      'mt_status': mtStatus,
    }.withoutNulls,
  );

  return firestoreData;
}

class MaterialTypeRecordDocumentEquality
    implements Equality<MaterialTypeRecord> {
  const MaterialTypeRecordDocumentEquality();

  @override
  bool equals(MaterialTypeRecord? e1, MaterialTypeRecord? e2) {
    const listEquality = ListEquality();
    return e1?.mtCreatedAt == e2?.mtCreatedAt &&
        e1?.mtLiID == e2?.mtLiID &&
        e1?.mtName == e2?.mtName &&
        e1?.mtStatus == e2?.mtStatus &&
        listEquality.equals(e1?.mtSection, e2?.mtSection);
  }

  @override
  int hash(MaterialTypeRecord? e) => const ListEquality()
      .hash([e?.mtCreatedAt, e?.mtLiID, e?.mtName, e?.mtStatus, e?.mtSection]);

  @override
  bool isValidKey(Object? o) => o is MaterialTypeRecord;
}
