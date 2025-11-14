// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class OhSaturdayStruct extends FFFirebaseStruct {
  OhSaturdayStruct({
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

  static OhSaturdayStruct fromMap(Map<String, dynamic> data) =>
      OhSaturdayStruct(
        close: data['close'] as DateTime?,
        enabled: data['enabled'] as bool?,
        open: data['open'] as DateTime?,
      );

  static OhSaturdayStruct? maybeFromMap(dynamic data) => data is Map
      ? OhSaturdayStruct.fromMap(data.cast<String, dynamic>())
      : null;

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

  static OhSaturdayStruct fromSerializableMap(Map<String, dynamic> data) =>
      OhSaturdayStruct(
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
  String toString() => 'OhSaturdayStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is OhSaturdayStruct &&
        close == other.close &&
        enabled == other.enabled &&
        open == other.open;
  }

  @override
  int get hashCode => const ListEquality().hash([close, enabled, open]);
}

OhSaturdayStruct createOhSaturdayStruct({
  DateTime? close,
  bool? enabled,
  DateTime? open,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    OhSaturdayStruct(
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

OhSaturdayStruct? updateOhSaturdayStruct(
  OhSaturdayStruct? ohSaturday, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    ohSaturday
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addOhSaturdayStructData(
  Map<String, dynamic> firestoreData,
  OhSaturdayStruct? ohSaturday,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (ohSaturday == null) {
    return;
  }
  if (ohSaturday.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && ohSaturday.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final ohSaturdayData = getOhSaturdayFirestoreData(ohSaturday, forFieldValue);
  final nestedData = ohSaturdayData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = ohSaturday.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getOhSaturdayFirestoreData(
  OhSaturdayStruct? ohSaturday, [
  bool forFieldValue = false,
]) {
  if (ohSaturday == null) {
    return {};
  }
  final firestoreData = mapToFirestore(ohSaturday.toMap());

  // Add any Firestore field values
  ohSaturday.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getOhSaturdayListFirestoreData(
  List<OhSaturdayStruct>? ohSaturdays,
) =>
    ohSaturdays?.map((e) => getOhSaturdayFirestoreData(e, true)).toList() ?? [];
