import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TransactionRecord extends FirestoreRecord {
  TransactionRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "tr_liID" field.
  DocumentReference? _trLiID;
  DocumentReference? get trLiID => _trLiID;
  bool hasTrLiID() => _trLiID != null;

  // "tr_maID" field.
  DocumentReference? _trMaID;
  DocumentReference? get trMaID => _trMaID;
  bool hasTrMaID() => _trMaID != null;

  // "tr_coID" field.
  DocumentReference? _trCoID;
  DocumentReference? get trCoID => _trCoID;
  bool hasTrCoID() => _trCoID != null;

  // "tr_drID" field.
  DocumentReference? _trDrID;
  DocumentReference? get trDrID => _trDrID;
  bool hasTrDrID() => _trDrID != null;

  // "tr_qr" field.
  String? _trQr;
  String get trQr => _trQr ?? '';
  bool hasTrQr() => _trQr != null;

  // "tr_status" field.
  String? _trStatus;
  String get trStatus => _trStatus ?? '';
  bool hasTrStatus() => _trStatus != null;

  // "tr_type" field.
  String? _trType;
  String get trType => _trType ?? '';
  bool hasTrType() => _trType != null;

  // "tr_usID" field.
  DocumentReference? _trUsID;
  DocumentReference? get trUsID => _trUsID;
  bool hasTrUsID() => _trUsID != null;

  // "tr_useDate" field.
  DateTime? _trUseDate;
  DateTime? get trUseDate => _trUseDate;
  bool hasTrUseDate() => _trUseDate != null;

  // "tr_dateDue" field.
  DateTime? _trDateDue;
  DateTime? get trDateDue => _trDateDue;
  bool hasTrDateDue() => _trDateDue != null;

  // "tr_sessionStart" field.
  DateTime? _trSessionStart;
  DateTime? get trSessionStart => _trSessionStart;
  bool hasTrSessionStart() => _trSessionStart != null;

  // "tr_sessionEnd" field.
  DateTime? _trSessionEnd;
  DateTime? get trSessionEnd => _trSessionEnd;
  bool hasTrSessionEnd() => _trSessionEnd != null;

  // "tr_format" field.
  String? _trFormat;
  String get trFormat => _trFormat ?? '';
  bool hasTrFormat() => _trFormat != null;

  // "tr_actualEnd" field.
  DateTime? _trActualEnd;
  DateTime? get trActualEnd => _trActualEnd;
  bool hasTrActualEnd() => _trActualEnd != null;

  // "tr_remarks" field.
  List<String>? _trRemarks;
  List<String> get trRemarks => _trRemarks ?? const [];
  bool hasTrRemarks() => _trRemarks != null;

  // "tr_modifiedBy" field.
  DocumentReference? _trModifiedBy;
  DocumentReference? get trModifiedBy => _trModifiedBy;
  bool hasTrModifiedBy() => _trModifiedBy != null;

  // "tr_createdAt" field.
  DateTime? _trCreatedAt;
  DateTime? get trCreatedAt => _trCreatedAt;
  bool hasTrCreatedAt() => _trCreatedAt != null;

  // "tr_updatedAt" field.
  DateTime? _trUpdatedAt;
  DateTime? get trUpdatedAt => _trUpdatedAt;
  bool hasTrUpdatedAt() => _trUpdatedAt != null;

  // "tr_accession" field.
  String? _trAccession;
  String get trAccession => _trAccession ?? '';
  bool hasTrAccession() => _trAccession != null;

  // "tr_pastDueDate" field.
  List<TrPastDueDateStruct>? _trPastDueDate;
  List<TrPastDueDateStruct> get trPastDueDate => _trPastDueDate ?? const [];
  bool hasTrPastDueDate() => _trPastDueDate != null;

  void _initializeFields() {
    _trLiID = snapshotData['tr_liID'] as DocumentReference?;
    _trMaID = snapshotData['tr_maID'] as DocumentReference?;
    _trCoID = snapshotData['tr_coID'] as DocumentReference?;
    _trDrID = snapshotData['tr_drID'] as DocumentReference?;
    _trQr = snapshotData['tr_qr'] as String?;
    _trStatus = snapshotData['tr_status'] as String?;
    _trType = snapshotData['tr_type'] as String?;
    _trUsID = snapshotData['tr_usID'] as DocumentReference?;
    _trUseDate = snapshotData['tr_useDate'] as DateTime?;
    _trDateDue = snapshotData['tr_dateDue'] as DateTime?;
    _trSessionStart = snapshotData['tr_sessionStart'] as DateTime?;
    _trSessionEnd = snapshotData['tr_sessionEnd'] as DateTime?;
    _trFormat = snapshotData['tr_format'] as String?;
    _trActualEnd = snapshotData['tr_actualEnd'] as DateTime?;
    _trRemarks = getDataList(snapshotData['tr_remarks']);
    _trModifiedBy = snapshotData['tr_modifiedBy'] as DocumentReference?;
    _trCreatedAt = snapshotData['tr_createdAt'] as DateTime?;
    _trUpdatedAt = snapshotData['tr_updatedAt'] as DateTime?;
    _trAccession = snapshotData['tr_accession'] as String?;
    _trPastDueDate = getStructList(
      snapshotData['tr_pastDueDate'],
      TrPastDueDateStruct.fromMap,
    );
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('transaction');

  static Stream<TransactionRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TransactionRecord.fromSnapshot(s));

  static Future<TransactionRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TransactionRecord.fromSnapshot(s));

  static TransactionRecord fromSnapshot(DocumentSnapshot snapshot) =>
      TransactionRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TransactionRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TransactionRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TransactionRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TransactionRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTransactionRecordData({
  DocumentReference? trLiID,
  DocumentReference? trMaID,
  DocumentReference? trCoID,
  DocumentReference? trDrID,
  String? trQr,
  String? trStatus,
  String? trType,
  DocumentReference? trUsID,
  DateTime? trUseDate,
  DateTime? trDateDue,
  DateTime? trSessionStart,
  DateTime? trSessionEnd,
  String? trFormat,
  DateTime? trActualEnd,
  DocumentReference? trModifiedBy,
  DateTime? trCreatedAt,
  DateTime? trUpdatedAt,
  String? trAccession,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'tr_liID': trLiID,
      'tr_maID': trMaID,
      'tr_coID': trCoID,
      'tr_drID': trDrID,
      'tr_qr': trQr,
      'tr_status': trStatus,
      'tr_type': trType,
      'tr_usID': trUsID,
      'tr_useDate': trUseDate,
      'tr_dateDue': trDateDue,
      'tr_sessionStart': trSessionStart,
      'tr_sessionEnd': trSessionEnd,
      'tr_format': trFormat,
      'tr_actualEnd': trActualEnd,
      'tr_modifiedBy': trModifiedBy,
      'tr_createdAt': trCreatedAt,
      'tr_updatedAt': trUpdatedAt,
      'tr_accession': trAccession,
    }.withoutNulls,
  );

  return firestoreData;
}

class TransactionRecordDocumentEquality implements Equality<TransactionRecord> {
  const TransactionRecordDocumentEquality();

  @override
  bool equals(TransactionRecord? e1, TransactionRecord? e2) {
    const listEquality = ListEquality();
    return e1?.trLiID == e2?.trLiID &&
        e1?.trMaID == e2?.trMaID &&
        e1?.trCoID == e2?.trCoID &&
        e1?.trDrID == e2?.trDrID &&
        e1?.trQr == e2?.trQr &&
        e1?.trStatus == e2?.trStatus &&
        e1?.trType == e2?.trType &&
        e1?.trUsID == e2?.trUsID &&
        e1?.trUseDate == e2?.trUseDate &&
        e1?.trDateDue == e2?.trDateDue &&
        e1?.trSessionStart == e2?.trSessionStart &&
        e1?.trSessionEnd == e2?.trSessionEnd &&
        e1?.trFormat == e2?.trFormat &&
        e1?.trActualEnd == e2?.trActualEnd &&
        listEquality.equals(e1?.trRemarks, e2?.trRemarks) &&
        e1?.trModifiedBy == e2?.trModifiedBy &&
        e1?.trCreatedAt == e2?.trCreatedAt &&
        e1?.trUpdatedAt == e2?.trUpdatedAt &&
        e1?.trAccession == e2?.trAccession &&
        listEquality.equals(e1?.trPastDueDate, e2?.trPastDueDate);
  }

  @override
  int hash(TransactionRecord? e) => const ListEquality().hash([
        e?.trLiID,
        e?.trMaID,
        e?.trCoID,
        e?.trDrID,
        e?.trQr,
        e?.trStatus,
        e?.trType,
        e?.trUsID,
        e?.trUseDate,
        e?.trDateDue,
        e?.trSessionStart,
        e?.trSessionEnd,
        e?.trFormat,
        e?.trActualEnd,
        e?.trRemarks,
        e?.trModifiedBy,
        e?.trCreatedAt,
        e?.trUpdatedAt,
        e?.trAccession,
        e?.trPastDueDate
      ]);

  @override
  bool isValidKey(Object? o) => o is TransactionRecord;
}
