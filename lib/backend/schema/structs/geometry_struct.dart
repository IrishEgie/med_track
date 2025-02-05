// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class GeometryStruct extends FFFirebaseStruct {
  GeometryStruct({
    String? type,
    List<double>? coordinates,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _type = type,
        _coordinates = coordinates,
        super(firestoreUtilData);

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  set type(String? val) => _type = val;

  bool hasType() => _type != null;

  // "coordinates" field.
  List<double>? _coordinates;
  List<double> get coordinates => _coordinates ?? const [];
  set coordinates(List<double>? val) => _coordinates = val;

  void updateCoordinates(Function(List<double>) updateFn) {
    updateFn(_coordinates ??= []);
  }

  bool hasCoordinates() => _coordinates != null;

  static GeometryStruct fromMap(Map<String, dynamic> data) => GeometryStruct(
        type: data['type'] as String?,
        coordinates: getDataList(data['coordinates']),
      );

  static GeometryStruct? maybeFromMap(dynamic data) =>
      data is Map ? GeometryStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'type': _type,
        'coordinates': _coordinates,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'type': serializeParam(
          _type,
          ParamType.String,
        ),
        'coordinates': serializeParam(
          _coordinates,
          ParamType.double,
          isList: true,
        ),
      }.withoutNulls;

  static GeometryStruct fromSerializableMap(Map<String, dynamic> data) =>
      GeometryStruct(
        type: deserializeParam(
          data['type'],
          ParamType.String,
          false,
        ),
        coordinates: deserializeParam<double>(
          data['coordinates'],
          ParamType.double,
          true,
        ),
      );

  @override
  String toString() => 'GeometryStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is GeometryStruct &&
        type == other.type &&
        listEquality.equals(coordinates, other.coordinates);
  }

  @override
  int get hashCode => const ListEquality().hash([type, coordinates]);
}

GeometryStruct createGeometryStruct({
  String? type,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    GeometryStruct(
      type: type,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

GeometryStruct? updateGeometryStruct(
  GeometryStruct? geometry, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    geometry
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addGeometryStructData(
  Map<String, dynamic> firestoreData,
  GeometryStruct? geometry,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (geometry == null) {
    return;
  }
  if (geometry.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && geometry.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final geometryData = getGeometryFirestoreData(geometry, forFieldValue);
  final nestedData = geometryData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = geometry.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getGeometryFirestoreData(
  GeometryStruct? geometry, [
  bool forFieldValue = false,
]) {
  if (geometry == null) {
    return {};
  }
  final firestoreData = mapToFirestore(geometry.toMap());

  // Add any Firestore field values
  geometry.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getGeometryListFirestoreData(
  List<GeometryStruct>? geometrys,
) =>
    geometrys?.map((e) => getGeometryFirestoreData(e, true)).toList() ?? [];
