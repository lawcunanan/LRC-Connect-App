// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LiOperatingStruct extends FFFirebaseStruct {
  LiOperatingStruct({
    OhMondayStruct? ohMonday,
    OhTuesdayStruct? ohTuesday,
    OhWednesdayStruct? ohWednesday,
    OhThursdayStruct? ohThursday,
    OhFridayStruct? ohFriday,
    OhSaturdayStruct? ohSaturday,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _ohMonday = ohMonday,
        _ohTuesday = ohTuesday,
        _ohWednesday = ohWednesday,
        _ohThursday = ohThursday,
        _ohFriday = ohFriday,
        _ohSaturday = ohSaturday,
        super(firestoreUtilData);

  // "oh_monday" field.
  OhMondayStruct? _ohMonday;
  OhMondayStruct get ohMonday => _ohMonday ?? OhMondayStruct();
  set ohMonday(OhMondayStruct? val) => _ohMonday = val;

  void updateOhMonday(Function(OhMondayStruct) updateFn) {
    updateFn(_ohMonday ??= OhMondayStruct());
  }

  bool hasOhMonday() => _ohMonday != null;

  // "oh_tuesday" field.
  OhTuesdayStruct? _ohTuesday;
  OhTuesdayStruct get ohTuesday => _ohTuesday ?? OhTuesdayStruct();
  set ohTuesday(OhTuesdayStruct? val) => _ohTuesday = val;

  void updateOhTuesday(Function(OhTuesdayStruct) updateFn) {
    updateFn(_ohTuesday ??= OhTuesdayStruct());
  }

  bool hasOhTuesday() => _ohTuesday != null;

  // "oh_wednesday" field.
  OhWednesdayStruct? _ohWednesday;
  OhWednesdayStruct get ohWednesday => _ohWednesday ?? OhWednesdayStruct();
  set ohWednesday(OhWednesdayStruct? val) => _ohWednesday = val;

  void updateOhWednesday(Function(OhWednesdayStruct) updateFn) {
    updateFn(_ohWednesday ??= OhWednesdayStruct());
  }

  bool hasOhWednesday() => _ohWednesday != null;

  // "oh_thursday" field.
  OhThursdayStruct? _ohThursday;
  OhThursdayStruct get ohThursday => _ohThursday ?? OhThursdayStruct();
  set ohThursday(OhThursdayStruct? val) => _ohThursday = val;

  void updateOhThursday(Function(OhThursdayStruct) updateFn) {
    updateFn(_ohThursday ??= OhThursdayStruct());
  }

  bool hasOhThursday() => _ohThursday != null;

  // "oh_friday" field.
  OhFridayStruct? _ohFriday;
  OhFridayStruct get ohFriday => _ohFriday ?? OhFridayStruct();
  set ohFriday(OhFridayStruct? val) => _ohFriday = val;

  void updateOhFriday(Function(OhFridayStruct) updateFn) {
    updateFn(_ohFriday ??= OhFridayStruct());
  }

  bool hasOhFriday() => _ohFriday != null;

  // "oh_saturday" field.
  OhSaturdayStruct? _ohSaturday;
  OhSaturdayStruct get ohSaturday => _ohSaturday ?? OhSaturdayStruct();
  set ohSaturday(OhSaturdayStruct? val) => _ohSaturday = val;

  void updateOhSaturday(Function(OhSaturdayStruct) updateFn) {
    updateFn(_ohSaturday ??= OhSaturdayStruct());
  }

  bool hasOhSaturday() => _ohSaturday != null;

  static LiOperatingStruct fromMap(Map<String, dynamic> data) =>
      LiOperatingStruct(
        ohMonday: data['oh_monday'] is OhMondayStruct
            ? data['oh_monday']
            : OhMondayStruct.maybeFromMap(data['oh_monday']),
        ohTuesday: data['oh_tuesday'] is OhTuesdayStruct
            ? data['oh_tuesday']
            : OhTuesdayStruct.maybeFromMap(data['oh_tuesday']),
        ohWednesday: data['oh_wednesday'] is OhWednesdayStruct
            ? data['oh_wednesday']
            : OhWednesdayStruct.maybeFromMap(data['oh_wednesday']),
        ohThursday: data['oh_thursday'] is OhThursdayStruct
            ? data['oh_thursday']
            : OhThursdayStruct.maybeFromMap(data['oh_thursday']),
        ohFriday: data['oh_friday'] is OhFridayStruct
            ? data['oh_friday']
            : OhFridayStruct.maybeFromMap(data['oh_friday']),
        ohSaturday: data['oh_saturday'] is OhSaturdayStruct
            ? data['oh_saturday']
            : OhSaturdayStruct.maybeFromMap(data['oh_saturday']),
      );

  static LiOperatingStruct? maybeFromMap(dynamic data) => data is Map
      ? LiOperatingStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'oh_monday': _ohMonday?.toMap(),
        'oh_tuesday': _ohTuesday?.toMap(),
        'oh_wednesday': _ohWednesday?.toMap(),
        'oh_thursday': _ohThursday?.toMap(),
        'oh_friday': _ohFriday?.toMap(),
        'oh_saturday': _ohSaturday?.toMap(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'oh_monday': serializeParam(
          _ohMonday,
          ParamType.DataStruct,
        ),
        'oh_tuesday': serializeParam(
          _ohTuesday,
          ParamType.DataStruct,
        ),
        'oh_wednesday': serializeParam(
          _ohWednesday,
          ParamType.DataStruct,
        ),
        'oh_thursday': serializeParam(
          _ohThursday,
          ParamType.DataStruct,
        ),
        'oh_friday': serializeParam(
          _ohFriday,
          ParamType.DataStruct,
        ),
        'oh_saturday': serializeParam(
          _ohSaturday,
          ParamType.DataStruct,
        ),
      }.withoutNulls;

  static LiOperatingStruct fromSerializableMap(Map<String, dynamic> data) =>
      LiOperatingStruct(
        ohMonday: deserializeStructParam(
          data['oh_monday'],
          ParamType.DataStruct,
          false,
          structBuilder: OhMondayStruct.fromSerializableMap,
        ),
        ohTuesday: deserializeStructParam(
          data['oh_tuesday'],
          ParamType.DataStruct,
          false,
          structBuilder: OhTuesdayStruct.fromSerializableMap,
        ),
        ohWednesday: deserializeStructParam(
          data['oh_wednesday'],
          ParamType.DataStruct,
          false,
          structBuilder: OhWednesdayStruct.fromSerializableMap,
        ),
        ohThursday: deserializeStructParam(
          data['oh_thursday'],
          ParamType.DataStruct,
          false,
          structBuilder: OhThursdayStruct.fromSerializableMap,
        ),
        ohFriday: deserializeStructParam(
          data['oh_friday'],
          ParamType.DataStruct,
          false,
          structBuilder: OhFridayStruct.fromSerializableMap,
        ),
        ohSaturday: deserializeStructParam(
          data['oh_saturday'],
          ParamType.DataStruct,
          false,
          structBuilder: OhSaturdayStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'LiOperatingStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is LiOperatingStruct &&
        ohMonday == other.ohMonday &&
        ohTuesday == other.ohTuesday &&
        ohWednesday == other.ohWednesday &&
        ohThursday == other.ohThursday &&
        ohFriday == other.ohFriday &&
        ohSaturday == other.ohSaturday;
  }

  @override
  int get hashCode => const ListEquality().hash(
      [ohMonday, ohTuesday, ohWednesday, ohThursday, ohFriday, ohSaturday]);
}

LiOperatingStruct createLiOperatingStruct({
  OhMondayStruct? ohMonday,
  OhTuesdayStruct? ohTuesday,
  OhWednesdayStruct? ohWednesday,
  OhThursdayStruct? ohThursday,
  OhFridayStruct? ohFriday,
  OhSaturdayStruct? ohSaturday,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    LiOperatingStruct(
      ohMonday: ohMonday ?? (clearUnsetFields ? OhMondayStruct() : null),
      ohTuesday: ohTuesday ?? (clearUnsetFields ? OhTuesdayStruct() : null),
      ohWednesday:
          ohWednesday ?? (clearUnsetFields ? OhWednesdayStruct() : null),
      ohThursday: ohThursday ?? (clearUnsetFields ? OhThursdayStruct() : null),
      ohFriday: ohFriday ?? (clearUnsetFields ? OhFridayStruct() : null),
      ohSaturday: ohSaturday ?? (clearUnsetFields ? OhSaturdayStruct() : null),
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

LiOperatingStruct? updateLiOperatingStruct(
  LiOperatingStruct? liOperating, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    liOperating
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addLiOperatingStructData(
  Map<String, dynamic> firestoreData,
  LiOperatingStruct? liOperating,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (liOperating == null) {
    return;
  }
  if (liOperating.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && liOperating.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final liOperatingData =
      getLiOperatingFirestoreData(liOperating, forFieldValue);
  final nestedData =
      liOperatingData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = liOperating.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getLiOperatingFirestoreData(
  LiOperatingStruct? liOperating, [
  bool forFieldValue = false,
]) {
  if (liOperating == null) {
    return {};
  }
  final firestoreData = mapToFirestore(liOperating.toMap());

  // Handle nested data for "oh_monday" field.
  addOhMondayStructData(
    firestoreData,
    liOperating.hasOhMonday() ? liOperating.ohMonday : null,
    'oh_monday',
    forFieldValue,
  );

  // Handle nested data for "oh_tuesday" field.
  addOhTuesdayStructData(
    firestoreData,
    liOperating.hasOhTuesday() ? liOperating.ohTuesday : null,
    'oh_tuesday',
    forFieldValue,
  );

  // Handle nested data for "oh_wednesday" field.
  addOhWednesdayStructData(
    firestoreData,
    liOperating.hasOhWednesday() ? liOperating.ohWednesday : null,
    'oh_wednesday',
    forFieldValue,
  );

  // Handle nested data for "oh_thursday" field.
  addOhThursdayStructData(
    firestoreData,
    liOperating.hasOhThursday() ? liOperating.ohThursday : null,
    'oh_thursday',
    forFieldValue,
  );

  // Handle nested data for "oh_friday" field.
  addOhFridayStructData(
    firestoreData,
    liOperating.hasOhFriday() ? liOperating.ohFriday : null,
    'oh_friday',
    forFieldValue,
  );

  // Handle nested data for "oh_saturday" field.
  addOhSaturdayStructData(
    firestoreData,
    liOperating.hasOhSaturday() ? liOperating.ohSaturday : null,
    'oh_saturday',
    forFieldValue,
  );

  // Add any Firestore field values
  liOperating.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getLiOperatingListFirestoreData(
  List<LiOperatingStruct>? liOperatings,
) =>
    liOperatings?.map((e) => getLiOperatingFirestoreData(e, true)).toList() ??
    [];
