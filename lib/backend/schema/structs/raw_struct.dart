// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RawStruct extends FFFirebaseStruct {
  RawStruct({
    int? osmId,
    String? amenity,
    String? osmType,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _osmId = osmId,
        _amenity = amenity,
        _osmType = osmType,
        super(firestoreUtilData);

  // "osm_id" field.
  int? _osmId;
  int get osmId => _osmId ?? 0;
  set osmId(int? val) => _osmId = val;

  void incrementOsmId(int amount) => osmId = osmId + amount;

  bool hasOsmId() => _osmId != null;

  // "amenity" field.
  String? _amenity;
  String get amenity => _amenity ?? '';
  set amenity(String? val) => _amenity = val;

  bool hasAmenity() => _amenity != null;

  // "osm_type" field.
  String? _osmType;
  String get osmType => _osmType ?? '';
  set osmType(String? val) => _osmType = val;

  bool hasOsmType() => _osmType != null;

  static RawStruct fromMap(Map<String, dynamic> data) => RawStruct(
        osmId: castToType<int>(data['osm_id']),
        amenity: data['amenity'] as String?,
        osmType: data['osm_type'] as String?,
      );

  static RawStruct? maybeFromMap(dynamic data) =>
      data is Map ? RawStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'osm_id': _osmId,
        'amenity': _amenity,
        'osm_type': _osmType,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'osm_id': serializeParam(
          _osmId,
          ParamType.int,
        ),
        'amenity': serializeParam(
          _amenity,
          ParamType.String,
        ),
        'osm_type': serializeParam(
          _osmType,
          ParamType.String,
        ),
      }.withoutNulls;

  static RawStruct fromSerializableMap(Map<String, dynamic> data) => RawStruct(
        osmId: deserializeParam(
          data['osm_id'],
          ParamType.int,
          false,
        ),
        amenity: deserializeParam(
          data['amenity'],
          ParamType.String,
          false,
        ),
        osmType: deserializeParam(
          data['osm_type'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'RawStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is RawStruct &&
        osmId == other.osmId &&
        amenity == other.amenity &&
        osmType == other.osmType;
  }

  @override
  int get hashCode => const ListEquality().hash([osmId, amenity, osmType]);
}

RawStruct createRawStruct({
  int? osmId,
  String? amenity,
  String? osmType,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    RawStruct(
      osmId: osmId,
      amenity: amenity,
      osmType: osmType,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

RawStruct? updateRawStruct(
  RawStruct? raw, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    raw
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addRawStructData(
  Map<String, dynamic> firestoreData,
  RawStruct? raw,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (raw == null) {
    return;
  }
  if (raw.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue && raw.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final rawData = getRawFirestoreData(raw, forFieldValue);
  final nestedData = rawData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = raw.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getRawFirestoreData(
  RawStruct? raw, [
  bool forFieldValue = false,
]) {
  if (raw == null) {
    return {};
  }
  final firestoreData = mapToFirestore(raw.toMap());

  // Add any Firestore field values
  raw.firestoreUtilData.fieldValues.forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getRawListFirestoreData(
  List<RawStruct>? raws,
) =>
    raws?.map((e) => getRawFirestoreData(e, true)).toList() ?? [];
