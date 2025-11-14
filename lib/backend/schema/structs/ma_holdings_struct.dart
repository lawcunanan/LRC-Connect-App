// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class MaHoldingsStruct extends FFFirebaseStruct {
  MaHoldingsStruct({
    String? hoAccess,
    String? hoVolume,
    String? hoCopy,
    String? hoStatus,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _hoAccess = hoAccess,
        _hoVolume = hoVolume,
        _hoCopy = hoCopy,
        _hoStatus = hoStatus,
        super(firestoreUtilData);

  // "ho_access" field.
  String? _hoAccess;
  String get hoAccess => _hoAccess ?? '';
  set hoAccess(String? val) => _hoAccess = val;

  bool hasHoAccess() => _hoAccess != null;

  // "ho_volume" field.
  String? _hoVolume;
  String get hoVolume => _hoVolume ?? '';
  set hoVolume(String? val) => _hoVolume = val;

  bool hasHoVolume() => _hoVolume != null;

  // "ho_copy" field.
  String? _hoCopy;
  String get hoCopy => _hoCopy ?? '';
  set hoCopy(String? val) => _hoCopy = val;

  bool hasHoCopy() => _hoCopy != null;

  // "ho_status" field.
  String? _hoStatus;
  String get hoStatus => _hoStatus ?? '';
  set hoStatus(String? val) => _hoStatus = val;

  bool hasHoStatus() => _hoStatus != null;

  static MaHoldingsStruct fromMap(Map<String, dynamic> data) =>
      MaHoldingsStruct(
        hoAccess: data['ho_access'] as String?,
        hoVolume: data['ho_volume'] as String?,
        hoCopy: data['ho_copy'] as String?,
        hoStatus: data['ho_status'] as String?,
      );

  static MaHoldingsStruct? maybeFromMap(dynamic data) => data is Map
      ? MaHoldingsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'ho_access': _hoAccess,
        'ho_volume': _hoVolume,
        'ho_copy': _hoCopy,
        'ho_status': _hoStatus,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'ho_access': serializeParam(
          _hoAccess,
          ParamType.String,
        ),
        'ho_volume': serializeParam(
          _hoVolume,
          ParamType.String,
        ),
        'ho_copy': serializeParam(
          _hoCopy,
          ParamType.String,
        ),
        'ho_status': serializeParam(
          _hoStatus,
          ParamType.String,
        ),
      }.withoutNulls;

  static MaHoldingsStruct fromSerializableMap(Map<String, dynamic> data) =>
      MaHoldingsStruct(
        hoAccess: deserializeParam(
          data['ho_access'],
          ParamType.String,
          false,
        ),
        hoVolume: deserializeParam(
          data['ho_volume'],
          ParamType.String,
          false,
        ),
        hoCopy: deserializeParam(
          data['ho_copy'],
          ParamType.String,
          false,
        ),
        hoStatus: deserializeParam(
          data['ho_status'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'MaHoldingsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is MaHoldingsStruct &&
        hoAccess == other.hoAccess &&
        hoVolume == other.hoVolume &&
        hoCopy == other.hoCopy &&
        hoStatus == other.hoStatus;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([hoAccess, hoVolume, hoCopy, hoStatus]);
}

MaHoldingsStruct createMaHoldingsStruct({
  String? hoAccess,
  String? hoVolume,
  String? hoCopy,
  String? hoStatus,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    MaHoldingsStruct(
      hoAccess: hoAccess,
      hoVolume: hoVolume,
      hoCopy: hoCopy,
      hoStatus: hoStatus,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

MaHoldingsStruct? updateMaHoldingsStruct(
  MaHoldingsStruct? maHoldings, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    maHoldings
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addMaHoldingsStructData(
  Map<String, dynamic> firestoreData,
  MaHoldingsStruct? maHoldings,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (maHoldings == null) {
    return;
  }
  if (maHoldings.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && maHoldings.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final maHoldingsData = getMaHoldingsFirestoreData(maHoldings, forFieldValue);
  final nestedData = maHoldingsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = maHoldings.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getMaHoldingsFirestoreData(
  MaHoldingsStruct? maHoldings, [
  bool forFieldValue = false,
]) {
  if (maHoldings == null) {
    return {};
  }
  final firestoreData = mapToFirestore(maHoldings.toMap());

  // Add any Firestore field values
  maHoldings.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getMaHoldingsListFirestoreData(
  List<MaHoldingsStruct>? maHoldingss,
) =>
    maHoldingss?.map((e) => getMaHoldingsFirestoreData(e, true)).toList() ?? [];
