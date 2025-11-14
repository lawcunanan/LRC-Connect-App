// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class BrStudentStruct extends FFFirebaseStruct {
  BrStudentStruct({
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

  static BrStudentStruct fromMap(Map<String, dynamic> data) => BrStudentStruct(
        borrowDays: castToType<int>(data['borrowDays']),
        maxItems: castToType<int>(data['maxItems']),
      );

  static BrStudentStruct? maybeFromMap(dynamic data) => data is Map
      ? BrStudentStruct.fromMap(data.cast<String, dynamic>())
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

  static BrStudentStruct fromSerializableMap(Map<String, dynamic> data) =>
      BrStudentStruct(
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
  String toString() => 'BrStudentStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is BrStudentStruct &&
        borrowDays == other.borrowDays &&
        maxItems == other.maxItems;
  }

  @override
  int get hashCode => const ListEquality().hash([borrowDays, maxItems]);
}

BrStudentStruct createBrStudentStruct({
  int? borrowDays,
  int? maxItems,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    BrStudentStruct(
      borrowDays: borrowDays,
      maxItems: maxItems,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

BrStudentStruct? updateBrStudentStruct(
  BrStudentStruct? brStudent, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    brStudent
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addBrStudentStructData(
  Map<String, dynamic> firestoreData,
  BrStudentStruct? brStudent,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (brStudent == null) {
    return;
  }
  if (brStudent.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && brStudent.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final brStudentData = getBrStudentFirestoreData(brStudent, forFieldValue);
  final nestedData = brStudentData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = brStudent.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getBrStudentFirestoreData(
  BrStudentStruct? brStudent, [
  bool forFieldValue = false,
]) {
  if (brStudent == null) {
    return {};
  }
  final firestoreData = mapToFirestore(brStudent.toMap());

  // Add any Firestore field values
  brStudent.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getBrStudentListFirestoreData(
  List<BrStudentStruct>? brStudents,
) =>
    brStudents?.map((e) => getBrStudentFirestoreData(e, true)).toList() ?? [];
