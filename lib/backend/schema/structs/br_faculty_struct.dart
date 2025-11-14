// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class BrFacultyStruct extends FFFirebaseStruct {
  BrFacultyStruct({
    int? borrowDays,
    int? maxItems,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _borrowDays = borrowDays,
        _maxItems = maxItems,
        super(firestoreUtilData);

  // "borrowDays" field.
  int? _borrowDays;
  int get borrowDays => _borrowDays ?? 0;
  set borrowDays(int? val) => _borrowDays = val;

  void incrementBorrowDays(int amount) => borrowDays = borrowDays + amount;

  bool hasBorrowDays() => _borrowDays != null;

  // "maxItems" field.
  int? _maxItems;
  int get maxItems => _maxItems ?? 0;
  set maxItems(int? val) => _maxItems = val;

  void incrementMaxItems(int amount) => maxItems = maxItems + amount;

  bool hasMaxItems() => _maxItems != null;

  static BrFacultyStruct fromMap(Map<String, dynamic> data) => BrFacultyStruct(
        borrowDays: castToType<int>(data['borrowDays']),
        maxItems: castToType<int>(data['maxItems']),
      );

  static BrFacultyStruct? maybeFromMap(dynamic data) => data is Map
      ? BrFacultyStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'borrowDays': _borrowDays,
        'maxItems': _maxItems,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'borrowDays': serializeParam(
          _borrowDays,
          ParamType.int,
        ),
        'maxItems': serializeParam(
          _maxItems,
          ParamType.int,
        ),
      }.withoutNulls;

  static BrFacultyStruct fromSerializableMap(Map<String, dynamic> data) =>
      BrFacultyStruct(
        borrowDays: deserializeParam(
          data['borrowDays'],
          ParamType.int,
          false,
        ),
        maxItems: deserializeParam(
          data['maxItems'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'BrFacultyStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is BrFacultyStruct &&
        borrowDays == other.borrowDays &&
        maxItems == other.maxItems;
  }

  @override
  int get hashCode => const ListEquality().hash([borrowDays, maxItems]);
}

BrFacultyStruct createBrFacultyStruct({
  int? borrowDays,
  int? maxItems,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    BrFacultyStruct(
      borrowDays: borrowDays,
      maxItems: maxItems,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

BrFacultyStruct? updateBrFacultyStruct(
  BrFacultyStruct? brFaculty, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    brFaculty
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addBrFacultyStructData(
  Map<String, dynamic> firestoreData,
  BrFacultyStruct? brFaculty,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (brFaculty == null) {
    return;
  }
  if (brFaculty.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && brFaculty.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final brFacultyData = getBrFacultyFirestoreData(brFaculty, forFieldValue);
  final nestedData = brFacultyData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = brFaculty.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getBrFacultyFirestoreData(
  BrFacultyStruct? brFaculty, [
  bool forFieldValue = false,
]) {
  if (brFaculty == null) {
    return {};
  }
  final firestoreData = mapToFirestore(brFaculty.toMap());

  // Add any Firestore field values
  brFaculty.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getBrFacultyListFirestoreData(
  List<BrFacultyStruct>? brFacultys,
) =>
    brFacultys?.map((e) => getBrFacultyFirestoreData(e, true)).toList() ?? [];
