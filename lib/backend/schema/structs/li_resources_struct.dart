// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class LiResourcesStruct extends FFFirebaseStruct {
  LiResourcesStruct({
    bool? computer,
    bool? discussion,
    bool? material,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _computer = computer,
        _discussion = discussion,
        _material = material,
        super(firestoreUtilData);

  // "computer" field.
  bool? _computer;
  bool get computer => _computer ?? false;
  set computer(bool? val) => _computer = val;

  bool hasComputer() => _computer != null;

  // "discussion" field.
  bool? _discussion;
  bool get discussion => _discussion ?? false;
  set discussion(bool? val) => _discussion = val;

  bool hasDiscussion() => _discussion != null;

  // "material" field.
  bool? _material;
  bool get material => _material ?? false;
  set material(bool? val) => _material = val;

  bool hasMaterial() => _material != null;

  static LiResourcesStruct fromMap(Map<String, dynamic> data) =>
      LiResourcesStruct(
        computer: data['computer'] as bool?,
        discussion: data['discussion'] as bool?,
        material: data['material'] as bool?,
      );

  static LiResourcesStruct? maybeFromMap(dynamic data) => data is Map
      ? LiResourcesStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'computer': _computer,
        'discussion': _discussion,
        'material': _material,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'computer': serializeParam(
          _computer,
          ParamType.bool,
        ),
        'discussion': serializeParam(
          _discussion,
          ParamType.bool,
        ),
        'material': serializeParam(
          _material,
          ParamType.bool,
        ),
      }.withoutNulls;

  static LiResourcesStruct fromSerializableMap(Map<String, dynamic> data) =>
      LiResourcesStruct(
        computer: deserializeParam(
          data['computer'],
          ParamType.bool,
          false,
        ),
        discussion: deserializeParam(
          data['discussion'],
          ParamType.bool,
          false,
        ),
        material: deserializeParam(
          data['material'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'LiResourcesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is LiResourcesStruct &&
        computer == other.computer &&
        discussion == other.discussion &&
        material == other.material;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([computer, discussion, material]);
}

LiResourcesStruct createLiResourcesStruct({
  bool? computer,
  bool? discussion,
  bool? material,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    LiResourcesStruct(
      computer: computer,
      discussion: discussion,
      material: material,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

LiResourcesStruct? updateLiResourcesStruct(
  LiResourcesStruct? liResources, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    liResources
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addLiResourcesStructData(
  Map<String, dynamic> firestoreData,
  LiResourcesStruct? liResources,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (liResources == null) {
    return;
  }
  if (liResources.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && liResources.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final liResourcesData =
      getLiResourcesFirestoreData(liResources, forFieldValue);
  final nestedData =
      liResourcesData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = liResources.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getLiResourcesFirestoreData(
  LiResourcesStruct? liResources, [
  bool forFieldValue = false,
]) {
  if (liResources == null) {
    return {};
  }
  final firestoreData = mapToFirestore(liResources.toMap());

  // Add any Firestore field values
  liResources.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getLiResourcesListFirestoreData(
  List<LiResourcesStruct>? liResourcess,
) =>
    liResourcess?.map((e) => getLiResourcesFirestoreData(e, true)).toList() ??
    [];
