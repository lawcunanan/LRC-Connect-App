import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class NewsAnnouncementsRecord extends FirestoreRecord {
  NewsAnnouncementsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "na_liID" field.
  DocumentReference? _naLiID;
  DocumentReference? get naLiID => _naLiID;
  bool hasNaLiID() => _naLiID != null;

  // "na_author" field.
  DocumentReference? _naAuthor;
  DocumentReference? get naAuthor => _naAuthor;
  bool hasNaAuthor() => _naAuthor != null;

  // "na_status" field.
  String? _naStatus;
  String get naStatus => _naStatus ?? '';
  bool hasNaStatus() => _naStatus != null;

  // "na_title" field.
  String? _naTitle;
  String get naTitle => _naTitle ?? '';
  bool hasNaTitle() => _naTitle != null;

  // "na_type" field.
  String? _naType;
  String get naType => _naType ?? '';
  bool hasNaType() => _naType != null;

  // "na_category" field.
  String? _naCategory;
  String get naCategory => _naCategory ?? '';
  bool hasNaCategory() => _naCategory != null;

  // "na_content" field.
  String? _naContent;
  String get naContent => _naContent ?? '';
  bool hasNaContent() => _naContent != null;

  // "na_readTime" field.
  String? _naReadTime;
  String get naReadTime => _naReadTime ?? '';
  bool hasNaReadTime() => _naReadTime != null;

  // "na_urgent" field.
  bool? _naUrgent;
  bool get naUrgent => _naUrgent ?? false;
  bool hasNaUrgent() => _naUrgent != null;

  // "na_views" field.
  int? _naViews;
  int get naViews => _naViews ?? 0;
  bool hasNaViews() => _naViews != null;

  // "na_visibility" field.
  String? _naVisibility;
  String get naVisibility => _naVisibility ?? '';
  bool hasNaVisibility() => _naVisibility != null;

  // "na_updatedAt" field.
  DateTime? _naUpdatedAt;
  DateTime? get naUpdatedAt => _naUpdatedAt;
  bool hasNaUpdatedAt() => _naUpdatedAt != null;

  // "na_createdAt" field.
  DateTime? _naCreatedAt;
  DateTime? get naCreatedAt => _naCreatedAt;
  bool hasNaCreatedAt() => _naCreatedAt != null;

  // "na_photoURL" field.
  String? _naPhotoURL;
  String get naPhotoURL => _naPhotoURL ?? '';
  bool hasNaPhotoURL() => _naPhotoURL != null;

  void _initializeFields() {
    _naLiID = snapshotData['na_liID'] as DocumentReference?;
    _naAuthor = snapshotData['na_author'] as DocumentReference?;
    _naStatus = snapshotData['na_status'] as String?;
    _naTitle = snapshotData['na_title'] as String?;
    _naType = snapshotData['na_type'] as String?;
    _naCategory = snapshotData['na_category'] as String?;
    _naContent = snapshotData['na_content'] as String?;
    _naReadTime = snapshotData['na_readTime'] as String?;
    _naUrgent = snapshotData['na_urgent'] as bool?;
    _naViews = castToType<int>(snapshotData['na_views']);
    _naVisibility = snapshotData['na_visibility'] as String?;
    _naUpdatedAt = snapshotData['na_updatedAt'] as DateTime?;
    _naCreatedAt = snapshotData['na_createdAt'] as DateTime?;
    _naPhotoURL = snapshotData['na_photoURL'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('news_announcements');

  static Stream<NewsAnnouncementsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => NewsAnnouncementsRecord.fromSnapshot(s));

  static Future<NewsAnnouncementsRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => NewsAnnouncementsRecord.fromSnapshot(s));

  static NewsAnnouncementsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      NewsAnnouncementsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static NewsAnnouncementsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      NewsAnnouncementsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'NewsAnnouncementsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is NewsAnnouncementsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createNewsAnnouncementsRecordData({
  DocumentReference? naLiID,
  DocumentReference? naAuthor,
  String? naStatus,
  String? naTitle,
  String? naType,
  String? naCategory,
  String? naContent,
  String? naReadTime,
  bool? naUrgent,
  int? naViews,
  String? naVisibility,
  DateTime? naUpdatedAt,
  DateTime? naCreatedAt,
  String? naPhotoURL,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'na_liID': naLiID,
      'na_author': naAuthor,
      'na_status': naStatus,
      'na_title': naTitle,
      'na_type': naType,
      'na_category': naCategory,
      'na_content': naContent,
      'na_readTime': naReadTime,
      'na_urgent': naUrgent,
      'na_views': naViews,
      'na_visibility': naVisibility,
      'na_updatedAt': naUpdatedAt,
      'na_createdAt': naCreatedAt,
      'na_photoURL': naPhotoURL,
    }.withoutNulls,
  );

  return firestoreData;
}

class NewsAnnouncementsRecordDocumentEquality
    implements Equality<NewsAnnouncementsRecord> {
  const NewsAnnouncementsRecordDocumentEquality();

  @override
  bool equals(NewsAnnouncementsRecord? e1, NewsAnnouncementsRecord? e2) {
    return e1?.naLiID == e2?.naLiID &&
        e1?.naAuthor == e2?.naAuthor &&
        e1?.naStatus == e2?.naStatus &&
        e1?.naTitle == e2?.naTitle &&
        e1?.naType == e2?.naType &&
        e1?.naCategory == e2?.naCategory &&
        e1?.naContent == e2?.naContent &&
        e1?.naReadTime == e2?.naReadTime &&
        e1?.naUrgent == e2?.naUrgent &&
        e1?.naViews == e2?.naViews &&
        e1?.naVisibility == e2?.naVisibility &&
        e1?.naUpdatedAt == e2?.naUpdatedAt &&
        e1?.naCreatedAt == e2?.naCreatedAt &&
        e1?.naPhotoURL == e2?.naPhotoURL;
  }

  @override
  int hash(NewsAnnouncementsRecord? e) => const ListEquality().hash([
        e?.naLiID,
        e?.naAuthor,
        e?.naStatus,
        e?.naTitle,
        e?.naType,
        e?.naCategory,
        e?.naContent,
        e?.naReadTime,
        e?.naUrgent,
        e?.naViews,
        e?.naVisibility,
        e?.naUpdatedAt,
        e?.naCreatedAt,
        e?.naPhotoURL
      ]);

  @override
  bool isValidKey(Object? o) => o is NewsAnnouncementsRecord;
}
