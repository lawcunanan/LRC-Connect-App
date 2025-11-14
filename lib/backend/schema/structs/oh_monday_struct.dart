// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class OhMondayStruct extends FFFirebaseStruct {
  OhMondayStruct({
    DateTime? close,
    bool? enabled,
    DateTime? open,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _close = close,
        _enabled = enabled,
        _open = open,
        super(firestoreUtilData);

  // "close" field.
  DateTime? _close;
  DateTime? get close => _close;
  set close(DateTime? val) => _close = val;

  bool hasClose() => _close != null;

  // "enabled" field.
  bool? _enabled;
  bool get enabled => _enabled ?? false;
  set enabled(bool? val) => _enabled = val;

  bool hasEnabled() => _enabled != null;

  // "open" field.
  DateTime? _open;
  DateTime? get open => _open;
  set open(DateTime? val) => _open = val;

  bool hasOpen() => _open != null;

  static OhMondayStruct fromMap(Map<String, dynamic> data) => OhMondayStruct(
        close: data['close'] as DateTime?,
        enabled: data['enabled'] as bool?,
        open: data['open'] as DateTime?,
      );

  static OhMondayStruct? maybeFromMap(dynamic data) =>
      data is Map ? OhMondayStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'close': _close,
        'enabled': _enabled,
        'open': _open,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'close': serializeParam(
          _close,
          ParamType.DateTime,
        ),
        'enabled': serializeParam(
          _enabled,
          ParamType.bool,
        ),
        'open': serializeParam(
          _open,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static OhMondayStruct fromSerializableMap(Map<String, dynamic> data) =>
      OhMondayStruct(
        close: deserializeParam(
          data['close'],
          ParamType.DateTime,
          false,
        ),
        enabled: deserializeParam(
          data['enabled'],
          ParamType.bool,
          false,
        ),
        open: deserializeParam(
          data['open'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'OhMondayStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is OhMondayStruct &&
        close == other.close &&
        enabled == other.enabled &&
        open == other.open;
  }

  @override
  int get hashCode => const ListEquality().hash([close, enabled, open]);
}

OhMondayStruct createOhMondayStruct({
  DateTime? close,
  bool? enabled,
  DateTime? open,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    OhMondayStruct(
      close: close,
      enabled: enabled,
      open: open,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

OhMondayStruct? updateOhMondayStruct(
  OhMondayStruct? ohMonday, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    ohMonday
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addOhMondayStructData(
  Map<String, dynamic> firestoreData,
  OhMondayStruct? ohMonday,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (ohMonday == null) {
    return;
  }
  if (ohMonday.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && ohMonday.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final ohMondayData = getOhMondayFirestoreData(ohMonday, forFieldValue);
  final nestedData = ohMondayData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = ohMonday.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getOhMondayFirestoreData(
  OhMondayStruct? ohMonday, [
  bool forFieldValue = false,
]) {
  if (ohMonday == null) {
    return {};
  }
  final firestoreData = mapToFirestore(ohMonday.toMap());

  // Add any Firestore field values
  ohMonday.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getOhMondayListFirestoreData(
  List<OhMondayStruct>? ohMondays,
) =>
    ohMondays?.map((e) => getOhMondayFirestoreData(e, true)).toList() ?? [];
