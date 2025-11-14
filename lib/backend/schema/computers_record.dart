import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ComputersRecord extends FirestoreRecord {
  ComputersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "co_assetTag" field.
  String? _coAssetTag;
  String get coAssetTag => _coAssetTag ?? '';
  bool hasCoAssetTag() => _coAssetTag != null;

  // "co_createdAt" field.
  DateTime? _coCreatedAt;
  DateTime? get coCreatedAt => _coCreatedAt;
  bool hasCoCreatedAt() => _coCreatedAt != null;

  // "co_description" field.
  String? _coDescription;
  String get coDescription => _coDescription ?? '';
  bool hasCoDescription() => _coDescription != null;

  // "co_liID" field.
  DocumentReference? _coLiID;
  DocumentReference? get coLiID => _coLiID;
  bool hasCoLiID() => _coLiID != null;

  // "co_name" field.
  String? _coName;
  String get coName => _coName ?? '';
  bool hasCoName() => _coName != null;

  // "co_qr" field.
  String? _coQr;
  String get coQr => _coQr ?? '';
  bool hasCoQr() => _coQr != null;

  // "co_specifications" field.
  String? _coSpecifications;
  String get coSpecifications => _coSpecifications ?? '';
  bool hasCoSpecifications() => _coSpecifications != null;

  // "co_status" field.
  String? _coStatus;
  String get coStatus => _coStatus ?? '';
  bool hasCoStatus() => _coStatus != null;

  // "co_photoURL" field.
  String? _coPhotoURL;
  String get coPhotoURL => _coPhotoURL ?? '';
  bool hasCoPhotoURL() => _coPhotoURL != null;

  // "co_maxDuration" field.
  DateTime? _coMaxDuration;
  DateTime? get coMaxDuration => _coMaxDuration;
  bool hasCoMaxDuration() => _coMaxDuration != null;

  // "co_minDuration" field.
  DateTime? _coMinDuration;
  DateTime? get coMinDuration => _coMinDuration;
  bool hasCoMinDuration() => _coMinDuration != null;

  // "co_updatedAt" field.
  DateTime? _coUpdatedAt;
  DateTime? get coUpdatedAt => _coUpdatedAt;
  bool hasCoUpdatedAt() => _coUpdatedAt != null;

  // "co_date" field.
  DateTime? _coDate;
  DateTime? get coDate => _coDate;
  bool hasCoDate() => _coDate != null;

  void _initializeFields() {
    _coAssetTag = snapshotData['co_assetTag'] as String?;
    _coCreatedAt = snapshotData['co_createdAt'] as DateTime?;
    _coDescription = snapshotData['co_description'] as String?;
    _coLiID = snapshotData['co_liID'] as DocumentReference?;
    _coName = snapshotData['co_name'] as String?;
    _coQr = snapshotData['co_qr'] as String?;
    _coSpecifications = snapshotData['co_specifications'] as String?;
    _coStatus = snapshotData['co_status'] as String?;
    _coPhotoURL = snapshotData['co_photoURL'] as String?;
    _coMaxDuration = snapshotData['co_maxDuration'] as DateTime?;
    _coMinDuration = snapshotData['co_minDuration'] as DateTime?;
    _coUpdatedAt = snapshotData['co_updatedAt'] as DateTime?;
    _coDate = snapshotData['co_date'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('computers');

  static Stream<ComputersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ComputersRecord.fromSnapshot(s));

  static Future<ComputersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ComputersRecord.fromSnapshot(s));

  static ComputersRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ComputersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ComputersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ComputersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ComputersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ComputersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createComputersRecordData({
  String? coAssetTag,
  DateTime? coCreatedAt,
  String? coDescription,
  DocumentReference? coLiID,
  String? coName,
  String? coQr,
  String? coSpecifications,
  String? coStatus,
  String? coPhotoURL,
  DateTime? coMaxDuration,
  DateTime? coMinDuration,
  DateTime? coUpdatedAt,
  DateTime? coDate,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'co_assetTag': coAssetTag,
      'co_createdAt': coCreatedAt,
      'co_description': coDescription,
      'co_liID': coLiID,
      'co_name': coName,
      'co_qr': coQr,
      'co_specifications': coSpecifications,
      'co_status': coStatus,
      'co_photoURL': coPhotoURL,
      'co_maxDuration': coMaxDuration,
      'co_minDuration': coMinDuration,
      'co_updatedAt': coUpdatedAt,
      'co_date': coDate,
    }.withoutNulls,
  );

  return firestoreData;
}

class ComputersRecordDocumentEquality implements Equality<ComputersRecord> {
  const ComputersRecordDocumentEquality();

  @override
  bool equals(ComputersRecord? e1, ComputersRecord? e2) {
    return e1?.coAssetTag == e2?.coAssetTag &&
        e1?.coCreatedAt == e2?.coCreatedAt &&
        e1?.coDescription == e2?.coDescription &&
        e1?.coLiID == e2?.coLiID &&
        e1?.coName == e2?.coName &&
        e1?.coQr == e2?.coQr &&
        e1?.coSpecifications == e2?.coSpecifications &&
        e1?.coStatus == e2?.coStatus &&
        e1?.coPhotoURL == e2?.coPhotoURL &&
        e1?.coMaxDuration == e2?.coMaxDuration &&
        e1?.coMinDuration == e2?.coMinDuration &&
        e1?.coUpdatedAt == e2?.coUpdatedAt &&
        e1?.coDate == e2?.coDate;
  }

  @override
  int hash(ComputersRecord? e) => const ListEquality().hash([
        e?.coAssetTag,
        e?.coCreatedAt,
        e?.coDescription,
        e?.coLiID,
        e?.coName,
        e?.coQr,
        e?.coSpecifications,
        e?.coStatus,
        e?.coPhotoURL,
        e?.coMaxDuration,
        e?.coMinDuration,
        e?.coUpdatedAt,
        e?.coDate
      ]);

  @override
  bool isValidKey(Object? o) => o is ComputersRecord;
}
