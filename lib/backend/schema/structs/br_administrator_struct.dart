// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class BrAdministratorStruct extends FFFirebaseStruct {
  BrAdministratorStruct({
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

  static BrAdministratorStruct fromMap(Map<String, dynamic> data) =>
      BrAdministratorStruct(
        borrowDays: castToType<int>(data['borrowDays']),
        maxItems: castToType<int>(data['maxItems']),
      );

  static BrAdministratorStruct? maybeFromMap(dynamic data) => data is Map
      ? BrAdministratorStruct.fromMap(data.cast<String, dynamic>())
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

  static BrAdministratorStruct fromSerializableMap(Map<String, dynamic> data) =>
      BrAdministratorStruct(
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
  String toString() => 'BrAdministratorStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is BrAdministratorStruct &&
        borrowDays == other.borrowDays &&
        maxItems == other.maxItems;
  }

  @override
  int get hashCode => const ListEquality().hash([borrowDays, maxItems]);
}

BrAdministratorStruct createBrAdministratorStruct({
  int? borrowDays,
  int? maxItems,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    BrAdministratorStruct(
      borrowDays: borrowDays,
      maxItems: maxItems,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

BrAdministratorStruct? updateBrAdministratorStruct(
  BrAdministratorStruct? brAdministrator, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    brAdministrator
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addBrAdministratorStructData(
  Map<String, dynamic> firestoreData,
  BrAdministratorStruct? brAdministrator,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (brAdministrator == null) {
    return;
  }
  if (brAdministrator.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && brAdministrator.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final brAdministratorData =
      getBrAdministratorFirestoreData(brAdministrator, forFieldValue);
  final nestedData =
      brAdministratorData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = brAdministrator.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getBrAdministratorFirestoreData(
  BrAdministratorStruct? brAdministrator, [
  bool forFieldValue = false,
]) {
  if (brAdministrator == null) {
    return {};
  }
  final firestoreData = mapToFirestore(brAdministrator.toMap());

  // Add any Firestore field values
  brAdministrator.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getBrAdministratorListFirestoreData(
  List<BrAdministratorStruct>? brAdministrators,
) =>
    brAdministrators
        ?.map((e) => getBrAdministratorFirestoreData(e, true))
        .toList() ??
    [];
