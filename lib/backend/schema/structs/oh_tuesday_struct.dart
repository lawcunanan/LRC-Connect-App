// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class OhTuesdayStruct extends FFFirebaseStruct {
  OhTuesdayStruct({
    DateTime? open,
    bool? enabled,
    DateTime? close,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _open = open,
        _enabled = enabled,
        _close = close,
        super(firestoreUtilData);

  // "open" field.
  DateTime? _open;
  DateTime? get open => _open;
  set open(DateTime? val) => _open = val;

  bool hasOpen() => _open != null;

  // "enabled" field.
  bool? _enabled;
  bool get enabled => _enabled ?? false;
  set enabled(bool? val) => _enabled = val;

  bool hasEnabled() => _enabled != null;

  // "close" field.
  DateTime? _close;
  DateTime? get close => _close;
  set close(DateTime? val) => _close = val;

  bool hasClose() => _close != null;

  static OhTuesdayStruct fromMap(Map<String, dynamic> data) => OhTuesdayStruct(
        open: data['open'] as DateTime?,
        enabled: data['enabled'] as bool?,
        close: data['close'] as DateTime?,
      );

  static OhTuesdayStruct? maybeFromMap(dynamic data) => data is Map
      ? OhTuesdayStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'open': _open,
        'enabled': _enabled,
        'close': _close,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'open': serializeParam(
          _open,
          ParamType.DateTime,
        ),
        'enabled': serializeParam(
          _enabled,
          ParamType.bool,
        ),
        'close': serializeParam(
          _close,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static OhTuesdayStruct fromSerializableMap(Map<String, dynamic> data) =>
      OhTuesdayStruct(
        open: deserializeParam(
          data['open'],
          ParamType.DateTime,
          false,
        ),
        enabled: deserializeParam(
          data['enabled'],
          ParamType.bool,
          false,
        ),
        close: deserializeParam(
          data['close'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'OhTuesdayStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is OhTuesdayStruct &&
        open == other.open &&
        enabled == other.enabled &&
        close == other.close;
  }

  @override
  int get hashCode => const ListEquality().hash([open, enabled, close]);
}

OhTuesdayStruct createOhTuesdayStruct({
  DateTime? open,
  bool? enabled,
  DateTime? close,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    OhTuesdayStruct(
      open: open,
      enabled: enabled,
      close: close,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

OhTuesdayStruct? updateOhTuesdayStruct(
  OhTuesdayStruct? ohTuesday, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    ohTuesday
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addOhTuesdayStructData(
  Map<String, dynamic> firestoreData,
  OhTuesdayStruct? ohTuesday,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (ohTuesday == null) {
    return;
  }
  if (ohTuesday.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && ohTuesday.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final ohTuesdayData = getOhTuesdayFirestoreData(ohTuesday, forFieldValue);
  final nestedData = ohTuesdayData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = ohTuesday.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getOhTuesdayFirestoreData(
  OhTuesdayStruct? ohTuesday, [
  bool forFieldValue = false,
]) {
  if (ohTuesday == null) {
    return {};
  }
  final firestoreData = mapToFirestore(ohTuesday.toMap());

  // Add any Firestore field values
  ohTuesday.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getOhTuesdayListFirestoreData(
  List<OhTuesdayStruct>? ohTuesdays,
) =>
    ohTuesdays?.map((e) => getOhTuesdayFirestoreData(e, true)).toList() ?? [];
