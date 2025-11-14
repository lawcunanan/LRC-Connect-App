// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class OhWednesdayStruct extends FFFirebaseStruct {
  OhWednesdayStruct({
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

  static OhWednesdayStruct fromMap(Map<String, dynamic> data) =>
      OhWednesdayStruct(
        open: data['open'] as DateTime?,
        enabled: data['enabled'] as bool?,
        close: data['close'] as DateTime?,
      );

  static OhWednesdayStruct? maybeFromMap(dynamic data) => data is Map
      ? OhWednesdayStruct.fromMap(data.cast<String, dynamic>())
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

  static OhWednesdayStruct fromSerializableMap(Map<String, dynamic> data) =>
      OhWednesdayStruct(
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
  String toString() => 'OhWednesdayStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is OhWednesdayStruct &&
        open == other.open &&
        enabled == other.enabled &&
        close == other.close;
  }

  @override
  int get hashCode => const ListEquality().hash([open, enabled, close]);
}

OhWednesdayStruct createOhWednesdayStruct({
  DateTime? open,
  bool? enabled,
  DateTime? close,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    OhWednesdayStruct(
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

OhWednesdayStruct? updateOhWednesdayStruct(
  OhWednesdayStruct? ohWednesday, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    ohWednesday
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addOhWednesdayStructData(
  Map<String, dynamic> firestoreData,
  OhWednesdayStruct? ohWednesday,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (ohWednesday == null) {
    return;
  }
  if (ohWednesday.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && ohWednesday.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final ohWednesdayData =
      getOhWednesdayFirestoreData(ohWednesday, forFieldValue);
  final nestedData =
      ohWednesdayData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = ohWednesday.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getOhWednesdayFirestoreData(
  OhWednesdayStruct? ohWednesday, [
  bool forFieldValue = false,
]) {
  if (ohWednesday == null) {
    return {};
  }
  final firestoreData = mapToFirestore(ohWednesday.toMap());

  // Add any Firestore field values
  ohWednesday.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getOhWednesdayListFirestoreData(
  List<OhWednesdayStruct>? ohWednesdays,
) =>
    ohWednesdays?.map((e) => getOhWednesdayFirestoreData(e, true)).toList() ??
    [];
