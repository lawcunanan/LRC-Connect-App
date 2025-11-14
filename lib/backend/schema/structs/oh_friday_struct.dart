// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class OhFridayStruct extends FFFirebaseStruct {
  OhFridayStruct({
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

  static OhFridayStruct fromMap(Map<String, dynamic> data) => OhFridayStruct(
        close: data['close'] as DateTime?,
        enabled: data['enabled'] as bool?,
        open: data['open'] as DateTime?,
      );

  static OhFridayStruct? maybeFromMap(dynamic data) =>
      data is Map ? OhFridayStruct.fromMap(data.cast<String, dynamic>()) : null;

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

  static OhFridayStruct fromSerializableMap(Map<String, dynamic> data) =>
      OhFridayStruct(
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
  String toString() => 'OhFridayStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is OhFridayStruct &&
        close == other.close &&
        enabled == other.enabled &&
        open == other.open;
  }

  @override
  int get hashCode => const ListEquality().hash([close, enabled, open]);
}

OhFridayStruct createOhFridayStruct({
  DateTime? close,
  bool? enabled,
  DateTime? open,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    OhFridayStruct(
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

OhFridayStruct? updateOhFridayStruct(
  OhFridayStruct? ohFriday, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    ohFriday
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addOhFridayStructData(
  Map<String, dynamic> firestoreData,
  OhFridayStruct? ohFriday,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (ohFriday == null) {
    return;
  }
  if (ohFriday.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && ohFriday.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final ohFridayData = getOhFridayFirestoreData(ohFriday, forFieldValue);
  final nestedData = ohFridayData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = ohFriday.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getOhFridayFirestoreData(
  OhFridayStruct? ohFriday, [
  bool forFieldValue = false,
]) {
  if (ohFriday == null) {
    return {};
  }
  final firestoreData = mapToFirestore(ohFriday.toMap());

  // Add any Firestore field values
  ohFriday.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getOhFridayListFirestoreData(
  List<OhFridayStruct>? ohFridays,
) =>
    ohFridays?.map((e) => getOhFridayFirestoreData(e, true)).toList() ?? [];
