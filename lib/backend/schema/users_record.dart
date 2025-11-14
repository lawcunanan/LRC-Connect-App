import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "us_qr" field.
  String? _usQr;
  String get usQr => _usQr ?? '';
  bool hasUsQr() => _usQr != null;

  // "us_status" field.
  String? _usStatus;
  String get usStatus => _usStatus ?? '';
  bool hasUsStatus() => _usStatus != null;

  // "us_reason" field.
  String? _usReason;
  String get usReason => _usReason ?? '';
  bool hasUsReason() => _usReason != null;

  // "us_fname" field.
  String? _usFname;
  String get usFname => _usFname ?? '';
  bool hasUsFname() => _usFname != null;

  // "us_mname" field.
  String? _usMname;
  String get usMname => _usMname ?? '';
  bool hasUsMname() => _usMname != null;

  // "us_lname" field.
  String? _usLname;
  String get usLname => _usLname ?? '';
  bool hasUsLname() => _usLname != null;

  // "us_suffix" field.
  String? _usSuffix;
  String get usSuffix => _usSuffix ?? '';
  bool hasUsSuffix() => _usSuffix != null;

  // "us_sex" field.
  String? _usSex;
  String get usSex => _usSex ?? '';
  bool hasUsSex() => _usSex != null;

  // "us_birthday" field.
  DateTime? _usBirthday;
  DateTime? get usBirthday => _usBirthday;
  bool hasUsBirthday() => _usBirthday != null;

  // "us_phoneNumber" field.
  String? _usPhoneNumber;
  String get usPhoneNumber => _usPhoneNumber ?? '';
  bool hasUsPhoneNumber() => _usPhoneNumber != null;

  // "us_email" field.
  String? _usEmail;
  String get usEmail => _usEmail ?? '';
  bool hasUsEmail() => _usEmail != null;

  // "us_schoolID" field.
  String? _usSchoolID;
  String get usSchoolID => _usSchoolID ?? '';
  bool hasUsSchoolID() => _usSchoolID != null;

  // "us_street" field.
  String? _usStreet;
  String get usStreet => _usStreet ?? '';
  bool hasUsStreet() => _usStreet != null;

  // "us_barangay" field.
  String? _usBarangay;
  String get usBarangay => _usBarangay ?? '';
  bool hasUsBarangay() => _usBarangay != null;

  // "us_municipal" field.
  String? _usMunicipal;
  String get usMunicipal => _usMunicipal ?? '';
  bool hasUsMunicipal() => _usMunicipal != null;

  // "us_province" field.
  String? _usProvince;
  String get usProvince => _usProvince ?? '';
  bool hasUsProvince() => _usProvince != null;

  // "us_createdAt" field.
  DateTime? _usCreatedAt;
  DateTime? get usCreatedAt => _usCreatedAt;
  bool hasUsCreatedAt() => _usCreatedAt != null;

  // "us_updatedAt" field.
  DateTime? _usUpdatedAt;
  DateTime? get usUpdatedAt => _usUpdatedAt;
  bool hasUsUpdatedAt() => _usUpdatedAt != null;

  // "us_type" field.
  String? _usType;
  String get usType => _usType ?? '';
  bool hasUsType() => _usType != null;

  // "us_level" field.
  String? _usLevel;
  String get usLevel => _usLevel ?? '';
  bool hasUsLevel() => _usLevel != null;

  // "us_liID" field.
  DocumentReference? _usLiID;
  DocumentReference? get usLiID => _usLiID;
  bool hasUsLiID() => _usLiID != null;

  // "us_library" field.
  List<UsLibraryStruct>? _usLibrary;
  List<UsLibraryStruct> get usLibrary => _usLibrary ?? const [];
  bool hasUsLibrary() => _usLibrary != null;

  // "us_photoURL" field.
  String? _usPhotoURL;
  String get usPhotoURL => _usPhotoURL ?? '';
  bool hasUsPhotoURL() => _usPhotoURL != null;

  // "us_courses" field.
  String? _usCourses;
  String get usCourses => _usCourses ?? '';
  bool hasUsCourses() => _usCourses != null;

  // "us_year" field.
  String? _usYear;
  String get usYear => _usYear ?? '';
  bool hasUsYear() => _usYear != null;

  // "us_tracks" field.
  String? _usTracks;
  String get usTracks => _usTracks ?? '';
  bool hasUsTracks() => _usTracks != null;

  // "us_strand" field.
  String? _usStrand;
  String get usStrand => _usStrand ?? '';
  bool hasUsStrand() => _usStrand != null;

  // "us_institute" field.
  String? _usInstitute;
  String get usInstitute => _usInstitute ?? '';
  bool hasUsInstitute() => _usInstitute != null;

  // "us_program" field.
  String? _usProgram;
  String get usProgram => _usProgram ?? '';
  bool hasUsProgram() => _usProgram != null;

  // "us_section" field.
  String? _usSection;
  String get usSection => _usSection ?? '';
  bool hasUsSection() => _usSection != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _usQr = snapshotData['us_qr'] as String?;
    _usStatus = snapshotData['us_status'] as String?;
    _usReason = snapshotData['us_reason'] as String?;
    _usFname = snapshotData['us_fname'] as String?;
    _usMname = snapshotData['us_mname'] as String?;
    _usLname = snapshotData['us_lname'] as String?;
    _usSuffix = snapshotData['us_suffix'] as String?;
    _usSex = snapshotData['us_sex'] as String?;
    _usBirthday = snapshotData['us_birthday'] as DateTime?;
    _usPhoneNumber = snapshotData['us_phoneNumber'] as String?;
    _usEmail = snapshotData['us_email'] as String?;
    _usSchoolID = snapshotData['us_schoolID'] as String?;
    _usStreet = snapshotData['us_street'] as String?;
    _usBarangay = snapshotData['us_barangay'] as String?;
    _usMunicipal = snapshotData['us_municipal'] as String?;
    _usProvince = snapshotData['us_province'] as String?;
    _usCreatedAt = snapshotData['us_createdAt'] as DateTime?;
    _usUpdatedAt = snapshotData['us_updatedAt'] as DateTime?;
    _usType = snapshotData['us_type'] as String?;
    _usLevel = snapshotData['us_level'] as String?;
    _usLiID = snapshotData['us_liID'] as DocumentReference?;
    _usLibrary = getStructList(
      snapshotData['us_library'],
      UsLibraryStruct.fromMap,
    );
    _usPhotoURL = snapshotData['us_photoURL'] as String?;
    _usCourses = snapshotData['us_courses'] as String?;
    _usYear = snapshotData['us_year'] as String?;
    _usTracks = snapshotData['us_tracks'] as String?;
    _usStrand = snapshotData['us_strand'] as String?;
    _usInstitute = snapshotData['us_institute'] as String?;
    _usProgram = snapshotData['us_program'] as String?;
    _usSection = snapshotData['us_section'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  String? usQr,
  String? usStatus,
  String? usReason,
  String? usFname,
  String? usMname,
  String? usLname,
  String? usSuffix,
  String? usSex,
  DateTime? usBirthday,
  String? usPhoneNumber,
  String? usEmail,
  String? usSchoolID,
  String? usStreet,
  String? usBarangay,
  String? usMunicipal,
  String? usProvince,
  DateTime? usCreatedAt,
  DateTime? usUpdatedAt,
  String? usType,
  String? usLevel,
  DocumentReference? usLiID,
  String? usPhotoURL,
  String? usCourses,
  String? usYear,
  String? usTracks,
  String? usStrand,
  String? usInstitute,
  String? usProgram,
  String? usSection,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'us_qr': usQr,
      'us_status': usStatus,
      'us_reason': usReason,
      'us_fname': usFname,
      'us_mname': usMname,
      'us_lname': usLname,
      'us_suffix': usSuffix,
      'us_sex': usSex,
      'us_birthday': usBirthday,
      'us_phoneNumber': usPhoneNumber,
      'us_email': usEmail,
      'us_schoolID': usSchoolID,
      'us_street': usStreet,
      'us_barangay': usBarangay,
      'us_municipal': usMunicipal,
      'us_province': usProvince,
      'us_createdAt': usCreatedAt,
      'us_updatedAt': usUpdatedAt,
      'us_type': usType,
      'us_level': usLevel,
      'us_liID': usLiID,
      'us_photoURL': usPhotoURL,
      'us_courses': usCourses,
      'us_year': usYear,
      'us_tracks': usTracks,
      'us_strand': usStrand,
      'us_institute': usInstitute,
      'us_program': usProgram,
      'us_section': usSection,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    const listEquality = ListEquality();
    return e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.usQr == e2?.usQr &&
        e1?.usStatus == e2?.usStatus &&
        e1?.usReason == e2?.usReason &&
        e1?.usFname == e2?.usFname &&
        e1?.usMname == e2?.usMname &&
        e1?.usLname == e2?.usLname &&
        e1?.usSuffix == e2?.usSuffix &&
        e1?.usSex == e2?.usSex &&
        e1?.usBirthday == e2?.usBirthday &&
        e1?.usPhoneNumber == e2?.usPhoneNumber &&
        e1?.usEmail == e2?.usEmail &&
        e1?.usSchoolID == e2?.usSchoolID &&
        e1?.usStreet == e2?.usStreet &&
        e1?.usBarangay == e2?.usBarangay &&
        e1?.usMunicipal == e2?.usMunicipal &&
        e1?.usProvince == e2?.usProvince &&
        e1?.usCreatedAt == e2?.usCreatedAt &&
        e1?.usUpdatedAt == e2?.usUpdatedAt &&
        e1?.usType == e2?.usType &&
        e1?.usLevel == e2?.usLevel &&
        e1?.usLiID == e2?.usLiID &&
        listEquality.equals(e1?.usLibrary, e2?.usLibrary) &&
        e1?.usPhotoURL == e2?.usPhotoURL &&
        e1?.usCourses == e2?.usCourses &&
        e1?.usYear == e2?.usYear &&
        e1?.usTracks == e2?.usTracks &&
        e1?.usStrand == e2?.usStrand &&
        e1?.usInstitute == e2?.usInstitute &&
        e1?.usProgram == e2?.usProgram &&
        e1?.usSection == e2?.usSection;
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.usQr,
        e?.usStatus,
        e?.usReason,
        e?.usFname,
        e?.usMname,
        e?.usLname,
        e?.usSuffix,
        e?.usSex,
        e?.usBirthday,
        e?.usPhoneNumber,
        e?.usEmail,
        e?.usSchoolID,
        e?.usStreet,
        e?.usBarangay,
        e?.usMunicipal,
        e?.usProvince,
        e?.usCreatedAt,
        e?.usUpdatedAt,
        e?.usType,
        e?.usLevel,
        e?.usLiID,
        e?.usLibrary,
        e?.usPhotoURL,
        e?.usCourses,
        e?.usYear,
        e?.usTracks,
        e?.usStrand,
        e?.usInstitute,
        e?.usProgram,
        e?.usSection
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
