// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class OhThursdayStruct extends FFFirebaseStruct {
  OhThursdayStruct({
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

  static OhThursdayStruct fromMap(Map<String, dynamic> data) =>
      OhThursdayStruct(
        open: data['open'] as DateTime?,
        enabled: data['enabled'] as bool?,
        close: data['close'] as DateTime?,
      );

  static OhThursdayStruct? maybeFromMap(dynamic data) => data is Map
      ? OhThursdayStruct.fromMap(data.cast<String, dynamic>())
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

  static OhThursdayStruct fromSerializableMap(Map<String, dynamic> data) =>
      OhThursdayStruct(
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
  String toString() => 'OhThursdayStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is OhThursdayStruct &&
        open == other.open &&
        enabled == other.enabled &&
        close == other.close;
  }

  @override
  int get hashCode => const ListEquality().hash([open, enabled, close]);
}

OhThursdayStruct createOhThursdayStruct({
  DateTime? open,
  bool? enabled,
  DateTime? close,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    OhThursdayStruct(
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

OhThursdayStruct? updateOhThursdayStruct(
  OhThursdayStruct? ohThursday, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    ohThursday
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addOhThursdayStructData(
  Map<String, dynamic> firestoreData,
  OhThursdayStruct? ohThursday,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (ohThursday == null) {
    return;
  }
  if (ohThursday.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && ohThursday.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final ohThursdayData = getOhThursdayFirestoreData(ohThursday, forFieldValue);
  final nestedData = ohThursdayData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = ohThursday.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getOhThursdayFirestoreData(
  OhThursdayStruct? ohThursday, [
  bool forFieldValue = false,
]) {
  if (ohThursday == null) {
    return {};
  }
  final firestoreData = mapToFirestore(ohThursday.toMap());

  // Add any Firestore field values
  ohThursday.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getOhThursdayListFirestoreData(
  List<OhThursdayStruct>? ohThursdays,
) =>
    ohThursdays?.map((e) => getOhThursdayFirestoreData(e, true)).toList() ?? [];
