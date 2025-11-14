// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MtSectionStruct extends FFFirebaseStruct {
  MtSectionStruct({
    String? mtSection,
    List<MtFieldsStruct>? mtFields,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _mtSection = mtSection,
        _mtFields = mtFields,
        super(firestoreUtilData);

  // "mt_section" field.
  String? _mtSection;
  String get mtSection => _mtSection ?? '';
  set mtSection(String? val) => _mtSection = val;

  bool hasMtSection() => _mtSection != null;

  // "mt_fields" field.
  List<MtFieldsStruct>? _mtFields;
  List<MtFieldsStruct> get mtFields => _mtFields ?? const [];
  set mtFields(List<MtFieldsStruct>? val) => _mtFields = val;

  void updateMtFields(Function(List<MtFieldsStruct>) updateFn) {
    updateFn(_mtFields ??= []);
  }

  bool hasMtFields() => _mtFields != null;

  static MtSectionStruct fromMap(Map<String, dynamic> data) => MtSectionStruct(
        mtSection: data['mt_section'] as String?,
        mtFields: getStructList(
          data['mt_fields'],
          MtFieldsStruct.fromMap,
        ),
      );

  static MtSectionStruct? maybeFromMap(dynamic data) => data is Map
      ? MtSectionStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'mt_section': _mtSection,
        'mt_fields': _mtFields?.map((e) => e.toMap()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'mt_section': serializeParam(
          _mtSection,
          ParamType.String,
        ),
        'mt_fields': serializeParam(
          _mtFields,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static MtSectionStruct fromSerializableMap(Map<String, dynamic> data) =>
      MtSectionStruct(
        mtSection: deserializeParam(
          data['mt_section'],
          ParamType.String,
          false,
        ),
        mtFields: deserializeStructParam<MtFieldsStruct>(
          data['mt_fields'],
          ParamType.DataStruct,
          true,
          structBuilder: MtFieldsStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'MtSectionStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is MtSectionStruct &&
        mtSection == other.mtSection &&
        listEquality.equals(mtFields, other.mtFields);
  }

  @override
  int get hashCode => const ListEquality().hash([mtSection, mtFields]);
}

MtSectionStruct createMtSectionStruct({
  String? mtSection,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    MtSectionStruct(
      mtSection: mtSection,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

MtSectionStruct? updateMtSectionStruct(
  MtSectionStruct? mtSectionStruct, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    mtSectionStruct
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addMtSectionStructData(
  Map<String, dynamic> firestoreData,
  MtSectionStruct? mtSectionStruct,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (mtSectionStruct == null) {
    return;
  }
  if (mtSectionStruct.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && mtSectionStruct.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final mtSectionStructData =
      getMtSectionFirestoreData(mtSectionStruct, forFieldValue);
  final nestedData =
      mtSectionStructData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = mtSectionStruct.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getMtSectionFirestoreData(
  MtSectionStruct? mtSectionStruct, [
  bool forFieldValue = false,
]) {
  if (mtSectionStruct == null) {
    return {};
  }
  final firestoreData = mapToFirestore(mtSectionStruct.toMap());

  // Add any Firestore field values
  mtSectionStruct.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getMtSectionListFirestoreData(
  List<MtSectionStruct>? mtSectionStructs,
) =>
    mtSectionStructs?.map((e) => getMtSectionFirestoreData(e, true)).toList() ??
    [];
