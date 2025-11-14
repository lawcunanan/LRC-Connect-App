import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LibraryRecord extends FirestoreRecord {
  LibraryRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "li_qr" field.
  String? _liQr;
  String get liQr => _liQr ?? '';
  bool hasLiQr() => _liQr != null;

  // "li_status" field.
  String? _liStatus;
  String get liStatus => _liStatus ?? '';
  bool hasLiStatus() => _liStatus != null;

  // "li_name" field.
  String? _liName;
  String get liName => _liName ?? '';
  bool hasLiName() => _liName != null;

  // "li_description" field.
  String? _liDescription;
  String get liDescription => _liDescription ?? '';
  bool hasLiDescription() => _liDescription != null;

  // "li_email" field.
  String? _liEmail;
  String get liEmail => _liEmail ?? '';
  bool hasLiEmail() => _liEmail != null;

  // "li_phone" field.
  String? _liPhone;
  String get liPhone => _liPhone ?? '';
  bool hasLiPhone() => _liPhone != null;

  // "li_schoolID" field.
  String? _liSchoolID;
  String get liSchoolID => _liSchoolID ?? '';
  bool hasLiSchoolID() => _liSchoolID != null;

  // "li_schoolname" field.
  String? _liSchoolname;
  String get liSchoolname => _liSchoolname ?? '';
  bool hasLiSchoolname() => _liSchoolname != null;

  // "li_usID" field.
  DocumentReference? _liUsID;
  DocumentReference? get liUsID => _liUsID;
  bool hasLiUsID() => _liUsID != null;

  // "li_createdAt" field.
  DateTime? _liCreatedAt;
  DateTime? get liCreatedAt => _liCreatedAt;
  bool hasLiCreatedAt() => _liCreatedAt != null;

  // "li_updatedAt" field.
  DateTime? _liUpdatedAt;
  DateTime? get liUpdatedAt => _liUpdatedAt;
  bool hasLiUpdatedAt() => _liUpdatedAt != null;

  // "li_resources" field.
  LiResourcesStruct? _liResources;
  LiResourcesStruct get liResources => _liResources ?? LiResourcesStruct();
  bool hasLiResources() => _liResources != null;

  // "li_photoURL" field.
  String? _liPhotoURL;
  String get liPhotoURL => _liPhotoURL ?? '';
  bool hasLiPhotoURL() => _liPhotoURL != null;

  // "li_borrowing" field.
  LiBorrowingStruct? _liBorrowing;
  LiBorrowingStruct get liBorrowing => _liBorrowing ?? LiBorrowingStruct();
  bool hasLiBorrowing() => _liBorrowing != null;

  // "li_operating" field.
  LiOperatingStruct? _liOperating;
  LiOperatingStruct get liOperating => _liOperating ?? LiOperatingStruct();
  bool hasLiOperating() => _liOperating != null;

  // "li_latlng" field.
  String? _liLatlng;
  String get liLatlng => _liLatlng ?? '';
  bool hasLiLatlng() => _liLatlng != null;

  // "li_address" field.
  String? _liAddress;
  String get liAddress => _liAddress ?? '';
  bool hasLiAddress() => _liAddress != null;

  void _initializeFields() {
    _liQr = snapshotData['li_qr'] as String?;
    _liStatus = snapshotData['li_status'] as String?;
    _liName = snapshotData['li_name'] as String?;
    _liDescription = snapshotData['li_description'] as String?;
    _liEmail = snapshotData['li_email'] as String?;
    _liPhone = snapshotData['li_phone'] as String?;
    _liSchoolID = snapshotData['li_schoolID'] as String?;
    _liSchoolname = snapshotData['li_schoolname'] as String?;
    _liUsID = snapshotData['li_usID'] as DocumentReference?;
    _liCreatedAt = snapshotData['li_createdAt'] as DateTime?;
    _liUpdatedAt = snapshotData['li_updatedAt'] as DateTime?;
    _liResources = snapshotData['li_resources'] is LiResourcesStruct
        ? snapshotData['li_resources']
        : LiResourcesStruct.maybeFromMap(snapshotData['li_resources']);
    _liPhotoURL = snapshotData['li_photoURL'] as String?;
    _liBorrowing = snapshotData['li_borrowing'] is LiBorrowingStruct
        ? snapshotData['li_borrowing']
        : LiBorrowingStruct.maybeFromMap(snapshotData['li_borrowing']);
    _liOperating = snapshotData['li_operating'] is LiOperatingStruct
        ? snapshotData['li_operating']
        : LiOperatingStruct.maybeFromMap(snapshotData['li_operating']);
    _liLatlng = snapshotData['li_latlng'] as String?;
    _liAddress = snapshotData['li_address'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('library');

  static Stream<LibraryRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => LibraryRecord.fromSnapshot(s));

  static Future<LibraryRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => LibraryRecord.fromSnapshot(s));

  static LibraryRecord fromSnapshot(DocumentSnapshot snapshot) =>
      LibraryRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static LibraryRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      LibraryRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'LibraryRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is LibraryRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createLibraryRecordData({
  String? liQr,
  String? liStatus,
  String? liName,
  String? liDescription,
  String? liEmail,
  String? liPhone,
  String? liSchoolID,
  String? liSchoolname,
  DocumentReference? liUsID,
  DateTime? liCreatedAt,
  DateTime? liUpdatedAt,
  LiResourcesStruct? liResources,
  String? liPhotoURL,
  LiBorrowingStruct? liBorrowing,
  LiOperatingStruct? liOperating,
  String? liLatlng,
  String? liAddress,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'li_qr': liQr,
      'li_status': liStatus,
      'li_name': liName,
      'li_description': liDescription,
      'li_email': liEmail,
      'li_phone': liPhone,
      'li_schoolID': liSchoolID,
      'li_schoolname': liSchoolname,
      'li_usID': liUsID,
      'li_createdAt': liCreatedAt,
      'li_updatedAt': liUpdatedAt,
      'li_resources': LiResourcesStruct().toMap(),
      'li_photoURL': liPhotoURL,
      'li_borrowing': LiBorrowingStruct().toMap(),
      'li_operating': LiOperatingStruct().toMap(),
      'li_latlng': liLatlng,
      'li_address': liAddress,
    }.withoutNulls,
  );

  // Handle nested data for "li_resources" field.
  addLiResourcesStructData(firestoreData, liResources, 'li_resources');

  // Handle nested data for "li_borrowing" field.
  addLiBorrowingStructData(firestoreData, liBorrowing, 'li_borrowing');

  // Handle nested data for "li_operating" field.
  addLiOperatingStructData(firestoreData, liOperating, 'li_operating');

  return firestoreData;
}

class LibraryRecordDocumentEquality implements Equality<LibraryRecord> {
  const LibraryRecordDocumentEquality();

  @override
  bool equals(LibraryRecord? e1, LibraryRecord? e2) {
    return e1?.liQr == e2?.liQr &&
        e1?.liStatus == e2?.liStatus &&
        e1?.liName == e2?.liName &&
        e1?.liDescription == e2?.liDescription &&
        e1?.liEmail == e2?.liEmail &&
        e1?.liPhone == e2?.liPhone &&
        e1?.liSchoolID == e2?.liSchoolID &&
        e1?.liSchoolname == e2?.liSchoolname &&
        e1?.liUsID == e2?.liUsID &&
        e1?.liCreatedAt == e2?.liCreatedAt &&
        e1?.liUpdatedAt == e2?.liUpdatedAt &&
        e1?.liResources == e2?.liResources &&
        e1?.liPhotoURL == e2?.liPhotoURL &&
        e1?.liBorrowing == e2?.liBorrowing &&
        e1?.liOperating == e2?.liOperating &&
        e1?.liLatlng == e2?.liLatlng &&
        e1?.liAddress == e2?.liAddress;
  }

  @override
  int hash(LibraryRecord? e) => const ListEquality().hash([
        e?.liQr,
        e?.liStatus,
        e?.liName,
        e?.liDescription,
        e?.liEmail,
        e?.liPhone,
        e?.liSchoolID,
        e?.liSchoolname,
        e?.liUsID,
        e?.liCreatedAt,
        e?.liUpdatedAt,
        e?.liResources,
        e?.liPhotoURL,
        e?.liBorrowing,
        e?.liOperating,
        e?.liLatlng,
        e?.liAddress
      ]);

  @override
  bool isValidKey(Object? o) => o is LibraryRecord;
}
