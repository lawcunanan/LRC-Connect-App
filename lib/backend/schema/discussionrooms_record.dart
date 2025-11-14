import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DiscussionroomsRecord extends FirestoreRecord {
  DiscussionroomsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "dr_createdAt" field.
  DateTime? _drCreatedAt;
  DateTime? get drCreatedAt => _drCreatedAt;
  bool hasDrCreatedAt() => _drCreatedAt != null;

  // "dr_description" field.
  String? _drDescription;
  String get drDescription => _drDescription ?? '';
  bool hasDrDescription() => _drDescription != null;

  // "dr_equipment" field.
  String? _drEquipment;
  String get drEquipment => _drEquipment ?? '';
  bool hasDrEquipment() => _drEquipment != null;

  // "dr_liID" field.
  DocumentReference? _drLiID;
  DocumentReference? get drLiID => _drLiID;
  bool hasDrLiID() => _drLiID != null;

  // "dr_name" field.
  String? _drName;
  String get drName => _drName ?? '';
  bool hasDrName() => _drName != null;

  // "dr_qr" field.
  String? _drQr;
  String get drQr => _drQr ?? '';
  bool hasDrQr() => _drQr != null;

  // "dr_status" field.
  String? _drStatus;
  String get drStatus => _drStatus ?? '';
  bool hasDrStatus() => _drStatus != null;

  // "dr_updatedAt" field.
  DateTime? _drUpdatedAt;
  DateTime? get drUpdatedAt => _drUpdatedAt;
  bool hasDrUpdatedAt() => _drUpdatedAt != null;

  // "dr_photoURL" field.
  String? _drPhotoURL;
  String get drPhotoURL => _drPhotoURL ?? '';
  bool hasDrPhotoURL() => _drPhotoURL != null;

  // "dr_capacity" field.
  String? _drCapacity;
  String get drCapacity => _drCapacity ?? '';
  bool hasDrCapacity() => _drCapacity != null;

  // "dr_maxDuration" field.
  DateTime? _drMaxDuration;
  DateTime? get drMaxDuration => _drMaxDuration;
  bool hasDrMaxDuration() => _drMaxDuration != null;

  // "dr_minDuration" field.
  DateTime? _drMinDuration;
  DateTime? get drMinDuration => _drMinDuration;
  bool hasDrMinDuration() => _drMinDuration != null;

  void _initializeFields() {
    _drCreatedAt = snapshotData['dr_createdAt'] as DateTime?;
    _drDescription = snapshotData['dr_description'] as String?;
    _drEquipment = snapshotData['dr_equipment'] as String?;
    _drLiID = snapshotData['dr_liID'] as DocumentReference?;
    _drName = snapshotData['dr_name'] as String?;
    _drQr = snapshotData['dr_qr'] as String?;
    _drStatus = snapshotData['dr_status'] as String?;
    _drUpdatedAt = snapshotData['dr_updatedAt'] as DateTime?;
    _drPhotoURL = snapshotData['dr_photoURL'] as String?;
    _drCapacity = snapshotData['dr_capacity'] as String?;
    _drMaxDuration = snapshotData['dr_maxDuration'] as DateTime?;
    _drMinDuration = snapshotData['dr_minDuration'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('discussionrooms');

  static Stream<DiscussionroomsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DiscussionroomsRecord.fromSnapshot(s));

  static Future<DiscussionroomsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DiscussionroomsRecord.fromSnapshot(s));

  static DiscussionroomsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DiscussionroomsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DiscussionroomsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DiscussionroomsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DiscussionroomsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DiscussionroomsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createDiscussionroomsRecordData({
  DateTime? drCreatedAt,
  String? drDescription,
  String? drEquipment,
  DocumentReference? drLiID,
  String? drName,
  String? drQr,
  String? drStatus,
  DateTime? drUpdatedAt,
  String? drPhotoURL,
  String? drCapacity,
  DateTime? drMaxDuration,
  DateTime? drMinDuration,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'dr_createdAt': drCreatedAt,
      'dr_description': drDescription,
      'dr_equipment': drEquipment,
      'dr_liID': drLiID,
      'dr_name': drName,
      'dr_qr': drQr,
      'dr_status': drStatus,
      'dr_updatedAt': drUpdatedAt,
      'dr_photoURL': drPhotoURL,
      'dr_capacity': drCapacity,
      'dr_maxDuration': drMaxDuration,
      'dr_minDuration': drMinDuration,
    }.withoutNulls,
  );

  return firestoreData;
}

class DiscussionroomsRecordDocumentEquality
    implements Equality<DiscussionroomsRecord> {
  const DiscussionroomsRecordDocumentEquality();

  @override
  bool equals(DiscussionroomsRecord? e1, DiscussionroomsRecord? e2) {
    return e1?.drCreatedAt == e2?.drCreatedAt &&
        e1?.drDescription == e2?.drDescription &&
        e1?.drEquipment == e2?.drEquipment &&
        e1?.drLiID == e2?.drLiID &&
        e1?.drName == e2?.drName &&
        e1?.drQr == e2?.drQr &&
        e1?.drStatus == e2?.drStatus &&
        e1?.drUpdatedAt == e2?.drUpdatedAt &&
        e1?.drPhotoURL == e2?.drPhotoURL &&
        e1?.drCapacity == e2?.drCapacity &&
        e1?.drMaxDuration == e2?.drMaxDuration &&
        e1?.drMinDuration == e2?.drMinDuration;
  }

  @override
  int hash(DiscussionroomsRecord? e) => const ListEquality().hash([
        e?.drCreatedAt,
        e?.drDescription,
        e?.drEquipment,
        e?.drLiID,
        e?.drName,
        e?.drQr,
        e?.drStatus,
        e?.drUpdatedAt,
        e?.drPhotoURL,
        e?.drCapacity,
        e?.drMaxDuration,
        e?.drMinDuration
      ]);

  @override
  bool isValidKey(Object? o) => o is DiscussionroomsRecord;
}
