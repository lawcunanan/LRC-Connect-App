import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AudittrailRecord extends FirestoreRecord {
  AudittrailRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "au_liID" field.
  DocumentReference? _auLiID;
  DocumentReference? get auLiID => _auLiID;
  bool hasAuLiID() => _auLiID != null;

  // "au_actionType" field.
  String? _auActionType;
  String get auActionType => _auActionType ?? '';
  bool hasAuActionType() => _auActionType != null;

  // "au_status" field.
  String? _auStatus;
  String get auStatus => _auStatus ?? '';
  bool hasAuStatus() => _auStatus != null;

  // "au_description" field.
  String? _auDescription;
  String get auDescription => _auDescription ?? '';
  bool hasAuDescription() => _auDescription != null;

  // "au_device" field.
  String? _auDevice;
  String get auDevice => _auDevice ?? '';
  bool hasAuDevice() => _auDevice != null;

  // "au_ipAddress" field.
  String? _auIpAddress;
  String get auIpAddress => _auIpAddress ?? '';
  bool hasAuIpAddress() => _auIpAddress != null;

  // "au_createdAt" field.
  DateTime? _auCreatedAt;
  DateTime? get auCreatedAt => _auCreatedAt;
  bool hasAuCreatedAt() => _auCreatedAt != null;

  // "au_usID" field.
  DocumentReference? _auUsID;
  DocumentReference? get auUsID => _auUsID;
  bool hasAuUsID() => _auUsID != null;

  void _initializeFields() {
    _auLiID = snapshotData['au_liID'] as DocumentReference?;
    _auActionType = snapshotData['au_actionType'] as String?;
    _auStatus = snapshotData['au_status'] as String?;
    _auDescription = snapshotData['au_description'] as String?;
    _auDevice = snapshotData['au_device'] as String?;
    _auIpAddress = snapshotData['au_ipAddress'] as String?;
    _auCreatedAt = snapshotData['au_createdAt'] as DateTime?;
    _auUsID = snapshotData['au_usID'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('audittrail');

  static Stream<AudittrailRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AudittrailRecord.fromSnapshot(s));

  static Future<AudittrailRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => AudittrailRecord.fromSnapshot(s));

  static AudittrailRecord fromSnapshot(DocumentSnapshot snapshot) =>
      AudittrailRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AudittrailRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AudittrailRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AudittrailRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AudittrailRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createAudittrailRecordData({
  DocumentReference? auLiID,
  String? auActionType,
  String? auStatus,
  String? auDescription,
  String? auDevice,
  String? auIpAddress,
  DateTime? auCreatedAt,
  DocumentReference? auUsID,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'au_liID': auLiID,
      'au_actionType': auActionType,
      'au_status': auStatus,
      'au_description': auDescription,
      'au_device': auDevice,
      'au_ipAddress': auIpAddress,
      'au_createdAt': auCreatedAt,
      'au_usID': auUsID,
    }.withoutNulls,
  );

  return firestoreData;
}

class AudittrailRecordDocumentEquality implements Equality<AudittrailRecord> {
  const AudittrailRecordDocumentEquality();

  @override
  bool equals(AudittrailRecord? e1, AudittrailRecord? e2) {
    return e1?.auLiID == e2?.auLiID &&
        e1?.auActionType == e2?.auActionType &&
        e1?.auStatus == e2?.auStatus &&
        e1?.auDescription == e2?.auDescription &&
        e1?.auDevice == e2?.auDevice &&
        e1?.auIpAddress == e2?.auIpAddress &&
        e1?.auCreatedAt == e2?.auCreatedAt &&
        e1?.auUsID == e2?.auUsID;
  }

  @override
  int hash(AudittrailRecord? e) => const ListEquality().hash([
        e?.auLiID,
        e?.auActionType,
        e?.auStatus,
        e?.auDescription,
        e?.auDevice,
        e?.auIpAddress,
        e?.auCreatedAt,
        e?.auUsID
      ]);

  @override
  bool isValidKey(Object? o) => o is AudittrailRecord;
}
