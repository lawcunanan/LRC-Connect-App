// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LiBorrowingStruct extends FFFirebaseStruct {
  LiBorrowingStruct({
    BrAdministratorStruct? brAdministrator,
    BrFacultyStruct? brFaculty,
    BrStudentStruct? brStudent,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _brAdministrator = brAdministrator,
        _brFaculty = brFaculty,
        _brStudent = brStudent,
        super(firestoreUtilData);

  // "br_administrator" field.
  BrAdministratorStruct? _brAdministrator;
  BrAdministratorStruct get brAdministrator =>
      _brAdministrator ?? BrAdministratorStruct();
  set brAdministrator(BrAdministratorStruct? val) => _brAdministrator = val;

  void updateBrAdministrator(Function(BrAdministratorStruct) updateFn) {
    updateFn(_brAdministrator ??= BrAdministratorStruct());
  }

  bool hasBrAdministrator() => _brAdministrator != null;

  // "br_faculty" field.
  BrFacultyStruct? _brFaculty;
  BrFacultyStruct get brFaculty => _brFaculty ?? BrFacultyStruct();
  set brFaculty(BrFacultyStruct? val) => _brFaculty = val;

  void updateBrFaculty(Function(BrFacultyStruct) updateFn) {
    updateFn(_brFaculty ??= BrFacultyStruct());
  }

  bool hasBrFaculty() => _brFaculty != null;

  // "br_student" field.
  BrStudentStruct? _brStudent;
  BrStudentStruct get brStudent => _brStudent ?? BrStudentStruct();
  set brStudent(BrStudentStruct? val) => _brStudent = val;

  void updateBrStudent(Function(BrStudentStruct) updateFn) {
    updateFn(_brStudent ??= BrStudentStruct());
  }

  bool hasBrStudent() => _brStudent != null;

  static LiBorrowingStruct fromMap(Map<String, dynamic> data) =>
      LiBorrowingStruct(
        brAdministrator: data['br_administrator'] is BrAdministratorStruct
            ? data['br_administrator']
            : BrAdministratorStruct.maybeFromMap(data['br_administrator']),
        brFaculty: data['br_faculty'] is BrFacultyStruct
            ? data['br_faculty']
            : BrFacultyStruct.maybeFromMap(data['br_faculty']),
        brStudent: data['br_student'] is BrStudentStruct
            ? data['br_student']
            : BrStudentStruct.maybeFromMap(data['br_student']),
      );

  static LiBorrowingStruct? maybeFromMap(dynamic data) => data is Map
      ? LiBorrowingStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'br_administrator': _brAdministrator?.toMap(),
        'br_faculty': _brFaculty?.toMap(),
        'br_student': _brStudent?.toMap(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'br_administrator': serializeParam(
          _brAdministrator,
          ParamType.DataStruct,
        ),
        'br_faculty': serializeParam(
          _brFaculty,
          ParamType.DataStruct,
        ),
        'br_student': serializeParam(
          _brStudent,
          ParamType.DataStruct,
        ),
      }.withoutNulls;

  static LiBorrowingStruct fromSerializableMap(Map<String, dynamic> data) =>
      LiBorrowingStruct(
        brAdministrator: deserializeStructParam(
          data['br_administrator'],
          ParamType.DataStruct,
          false,
          structBuilder: BrAdministratorStruct.fromSerializableMap,
        ),
        brFaculty: deserializeStructParam(
          data['br_faculty'],
          ParamType.DataStruct,
          false,
          structBuilder: BrFacultyStruct.fromSerializableMap,
        ),
        brStudent: deserializeStructParam(
          data['br_student'],
          ParamType.DataStruct,
          false,
          structBuilder: BrStudentStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'LiBorrowingStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is LiBorrowingStruct &&
        brAdministrator == other.brAdministrator &&
        brFaculty == other.brFaculty &&
        brStudent == other.brStudent;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([brAdministrator, brFaculty, brStudent]);
}

LiBorrowingStruct createLiBorrowingStruct({
  BrAdministratorStruct? brAdministrator,
  BrFacultyStruct? brFaculty,
  BrStudentStruct? brStudent,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    LiBorrowingStruct(
      brAdministrator: brAdministrator ??
          (clearUnsetFields ? BrAdministratorStruct() : null),
      brFaculty: brFaculty ?? (clearUnsetFields ? BrFacultyStruct() : null),
      brStudent: brStudent ?? (clearUnsetFields ? BrStudentStruct() : null),
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

LiBorrowingStruct? updateLiBorrowingStruct(
  LiBorrowingStruct? liBorrowing, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    liBorrowing
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addLiBorrowingStructData(
  Map<String, dynamic> firestoreData,
  LiBorrowingStruct? liBorrowing,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (liBorrowing == null) {
    return;
  }
  if (liBorrowing.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && liBorrowing.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final liBorrowingData =
      getLiBorrowingFirestoreData(liBorrowing, forFieldValue);
  final nestedData =
      liBorrowingData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = liBorrowing.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getLiBorrowingFirestoreData(
  LiBorrowingStruct? liBorrowing, [
  bool forFieldValue = false,
]) {
  if (liBorrowing == null) {
    return {};
  }
  final firestoreData = mapToFirestore(liBorrowing.toMap());

  // Handle nested data for "br_administrator" field.
  addBrAdministratorStructData(
    firestoreData,
    liBorrowing.hasBrAdministrator() ? liBorrowing.brAdministrator : null,
    'br_administrator',
    forFieldValue,
  );

  // Handle nested data for "br_faculty" field.
  addBrFacultyStructData(
    firestoreData,
    liBorrowing.hasBrFaculty() ? liBorrowing.brFaculty : null,
    'br_faculty',
    forFieldValue,
  );

  // Handle nested data for "br_student" field.
  addBrStudentStructData(
    firestoreData,
    liBorrowing.hasBrStudent() ? liBorrowing.brStudent : null,
    'br_student',
    forFieldValue,
  );

  // Add any Firestore field values
  liBorrowing.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getLiBorrowingListFirestoreData(
  List<LiBorrowingStruct>? liBorrowings,
) =>
    liBorrowings?.map((e) => getLiBorrowingFirestoreData(e, true)).toList() ??
    [];
