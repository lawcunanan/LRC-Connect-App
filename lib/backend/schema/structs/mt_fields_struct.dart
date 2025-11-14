// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class MtFieldsStruct extends FFFirebaseStruct {
  MtFieldsStruct({
    String? mtMarcTag,
    String? mtTitle,
    String? mtValue,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _mtMarcTag = mtMarcTag,
        _mtTitle = mtTitle,
        _mtValue = mtValue,
        super(firestoreUtilData);

  // "mt_marcTag" field.
  String? _mtMarcTag;
  String get mtMarcTag => _mtMarcTag ?? '';
  set mtMarcTag(String? val) => _mtMarcTag = val;

  bool hasMtMarcTag() => _mtMarcTag != null;

  // "mt_title" field.
  String? _mtTitle;
  String get mtTitle => _mtTitle ?? '';
  set mtTitle(String? val) => _mtTitle = val;

  bool hasMtTitle() => _mtTitle != null;

  // "mt_value" field.
  String? _mtValue;
  String get mtValue => _mtValue ?? '';
  set mtValue(String? val) => _mtValue = val;

  bool hasMtValue() => _mtValue != null;

  static MtFieldsStruct fromMap(Map<String, dynamic> data) => MtFieldsStruct(
        mtMarcTag: data['mt_marcTag'] as String?,
        mtTitle: data['mt_title'] as String?,
        mtValue: data['mt_value'] as String?,
      );

  static MtFieldsStruct? maybeFromMap(dynamic data) =>
      data is Map ? MtFieldsStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'mt_marcTag': _mtMarcTag,
        'mt_title': _mtTitle,
        'mt_value': _mtValue,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'mt_marcTag': serializeParam(
          _mtMarcTag,
          ParamType.String,
        ),
        'mt_title': serializeParam(
          _mtTitle,
          ParamType.String,
        ),
        'mt_value': serializeParam(
          _mtValue,
          ParamType.String,
        ),
      }.withoutNulls;

  static MtFieldsStruct fromSerializableMap(Map<String, dynamic> data) =>
      MtFieldsStruct(
        mtMarcTag: deserializeParam(
          data['mt_marcTag'],
          ParamType.String,
          false,
        ),
        mtTitle: deserializeParam(
          data['mt_title'],
          ParamType.String,
          false,
        ),
        mtValue: deserializeParam(
          data['mt_value'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'MtFieldsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is MtFieldsStruct &&
        mtMarcTag == other.mtMarcTag &&
        mtTitle == other.mtTitle &&
        mtValue == other.mtValue;
  }

  @override
  int get hashCode => const ListEquality().hash([mtMarcTag, mtTitle, mtValue]);
}

MtFieldsStruct createMtFieldsStruct({
  String? mtMarcTag,
  String? mtTitle,
  String? mtValue,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    MtFieldsStruct(
      mtMarcTag: mtMarcTag,
      mtTitle: mtTitle,
      mtValue: mtValue,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

MtFieldsStruct? updateMtFieldsStruct(
  MtFieldsStruct? mtFields, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    mtFields
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addMtFieldsStructData(
  Map<String, dynamic> firestoreData,
  MtFieldsStruct? mtFields,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (mtFields == null) {
    return;
  }
  if (mtFields.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && mtFields.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final mtFieldsData = getMtFieldsFirestoreData(mtFields, forFieldValue);
  final nestedData = mtFieldsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = mtFields.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getMtFieldsFirestoreData(
  MtFieldsStruct? mtFields, [
  bool forFieldValue = false,
]) {
  if (mtFields == null) {
    return {};
  }
  final firestoreData = mapToFirestore(mtFields.toMap());

  // Add any Firestore field values
  mtFields.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getMtFieldsListFirestoreData(
  List<MtFieldsStruct>? mtFieldss,
) =>
    mtFieldss?.map((e) => getMtFieldsFirestoreData(e, true)).toList() ?? [];
