// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class TrPastDueDateStruct extends FFFirebaseStruct {
  TrPastDueDateStruct({
    DateTime? previousDue,
    DateTime? renewedAt,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _previousDue = previousDue,
        _renewedAt = renewedAt,
        super(firestoreUtilData);

  // "previousDue" field.
  DateTime? _previousDue;
  DateTime? get previousDue => _previousDue;
  set previousDue(DateTime? val) => _previousDue = val;

  bool hasPreviousDue() => _previousDue != null;

  // "renewedAt" field.
  DateTime? _renewedAt;
  DateTime? get renewedAt => _renewedAt;
  set renewedAt(DateTime? val) => _renewedAt = val;

  bool hasRenewedAt() => _renewedAt != null;

  static TrPastDueDateStruct fromMap(Map<String, dynamic> data) =>
      TrPastDueDateStruct(
        previousDue: data['previousDue'] as DateTime?,
        renewedAt: data['renewedAt'] as DateTime?,
      );

  static TrPastDueDateStruct? maybeFromMap(dynamic data) => data is Map
      ? TrPastDueDateStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'previousDue': _previousDue,
        'renewedAt': _renewedAt,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'previousDue': serializeParam(
          _previousDue,
          ParamType.DateTime,
        ),
        'renewedAt': serializeParam(
          _renewedAt,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static TrPastDueDateStruct fromSerializableMap(Map<String, dynamic> data) =>
      TrPastDueDateStruct(
        previousDue: deserializeParam(
          data['previousDue'],
          ParamType.DateTime,
          false,
        ),
        renewedAt: deserializeParam(
          data['renewedAt'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'TrPastDueDateStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TrPastDueDateStruct &&
        previousDue == other.previousDue &&
        renewedAt == other.renewedAt;
  }

  @override
  int get hashCode => const ListEquality().hash([previousDue, renewedAt]);
}

TrPastDueDateStruct createTrPastDueDateStruct({
  DateTime? previousDue,
  DateTime? renewedAt,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    TrPastDueDateStruct(
      previousDue: previousDue,
      renewedAt: renewedAt,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

TrPastDueDateStruct? updateTrPastDueDateStruct(
  TrPastDueDateStruct? trPastDueDate, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    trPastDueDate
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addTrPastDueDateStructData(
  Map<String, dynamic> firestoreData,
  TrPastDueDateStruct? trPastDueDate,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (trPastDueDate == null) {
    return;
  }
  if (trPastDueDate.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && trPastDueDate.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final trPastDueDateData =
      getTrPastDueDateFirestoreData(trPastDueDate, forFieldValue);
  final nestedData =
      trPastDueDateData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = trPastDueDate.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getTrPastDueDateFirestoreData(
  TrPastDueDateStruct? trPastDueDate, [
  bool forFieldValue = false,
]) {
  if (trPastDueDate == null) {
    return {};
  }
  final firestoreData = mapToFirestore(trPastDueDate.toMap());

  // Add any Firestore field values
  trPastDueDate.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getTrPastDueDateListFirestoreData(
  List<TrPastDueDateStruct>? trPastDueDates,
) =>
    trPastDueDates
        ?.map((e) => getTrPastDueDateFirestoreData(e, true))
        .toList() ??
    [];
