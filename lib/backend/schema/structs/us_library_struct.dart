// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class UsLibraryStruct extends FFFirebaseStruct {
  UsLibraryStruct({
    String? usLevel,
    DocumentReference? usLiID,
    String? usType,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _usLevel = usLevel,
        _usLiID = usLiID,
        _usType = usType,
        super(firestoreUtilData);

  // "us_level" field.
  String? _usLevel;
  String get usLevel => _usLevel ?? '';
  set usLevel(String? val) => _usLevel = val;

  bool hasUsLevel() => _usLevel != null;

  // "us_liID" field.
  DocumentReference? _usLiID;
  DocumentReference? get usLiID => _usLiID;
  set usLiID(DocumentReference? val) => _usLiID = val;

  bool hasUsLiID() => _usLiID != null;

  // "us_type" field.
  String? _usType;
  String get usType => _usType ?? '';
  set usType(String? val) => _usType = val;

  bool hasUsType() => _usType != null;

  static UsLibraryStruct fromMap(Map<String, dynamic> data) => UsLibraryStruct(
        usLevel: data['us_level'] as String?,
        usLiID: data['us_liID'] as DocumentReference?,
        usType: data['us_type'] as String?,
      );

  static UsLibraryStruct? maybeFromMap(dynamic data) => data is Map
      ? UsLibraryStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'us_level': _usLevel,
        'us_liID': _usLiID,
        'us_type': _usType,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'us_level': serializeParam(
          _usLevel,
          ParamType.String,
        ),
        'us_liID': serializeParam(
          _usLiID,
          ParamType.DocumentReference,
        ),
        'us_type': serializeParam(
          _usType,
          ParamType.String,
        ),
      }.withoutNulls;

  static UsLibraryStruct fromSerializableMap(Map<String, dynamic> data) =>
      UsLibraryStruct(
        usLevel: deserializeParam(
          data['us_level'],
          ParamType.String,
          false,
        ),
        usLiID: deserializeParam(
          data['us_liID'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['library'],
        ),
        usType: deserializeParam(
          data['us_type'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'UsLibraryStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is UsLibraryStruct &&
        usLevel == other.usLevel &&
        usLiID == other.usLiID &&
        usType == other.usType;
  }

  @override
  int get hashCode => const ListEquality().hash([usLevel, usLiID, usType]);
}

UsLibraryStruct createUsLibraryStruct({
  String? usLevel,
  DocumentReference? usLiID,
  String? usType,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    UsLibraryStruct(
      usLevel: usLevel,
      usLiID: usLiID,
      usType: usType,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

UsLibraryStruct? updateUsLibraryStruct(
  UsLibraryStruct? usLibrary, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    usLibrary
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addUsLibraryStructData(
  Map<String, dynamic> firestoreData,
  UsLibraryStruct? usLibrary,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (usLibrary == null) {
    return;
  }
  if (usLibrary.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && usLibrary.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final usLibraryData = getUsLibraryFirestoreData(usLibrary, forFieldValue);
  final nestedData = usLibraryData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = usLibrary.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getUsLibraryFirestoreData(
  UsLibraryStruct? usLibrary, [
  bool forFieldValue = false,
]) {
  if (usLibrary == null) {
    return {};
  }
  final firestoreData = mapToFirestore(usLibrary.toMap());

  // Add any Firestore field values
  usLibrary.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getUsLibraryListFirestoreData(
  List<UsLibraryStruct>? usLibrarys,
) =>
    usLibrarys?.map((e) => getUsLibraryFirestoreData(e, true)).toList() ?? [];
