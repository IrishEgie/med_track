// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FeaturesStruct extends FFFirebaseStruct {
  FeaturesStruct({
    String? type,
    PropertiesStruct? properties,
    GeometryStruct? geometry,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _type = type,
        _properties = properties,
        _geometry = geometry,
        super(firestoreUtilData);

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  set type(String? val) => _type = val;

  bool hasType() => _type != null;

  // "properties" field.
  PropertiesStruct? _properties;
  PropertiesStruct get properties => _properties ?? PropertiesStruct();
  set properties(PropertiesStruct? val) => _properties = val;

  void updateProperties(Function(PropertiesStruct) updateFn) {
    updateFn(_properties ??= PropertiesStruct());
  }

  bool hasProperties() => _properties != null;

  // "geometry" field.
  GeometryStruct? _geometry;
  GeometryStruct get geometry => _geometry ?? GeometryStruct();
  set geometry(GeometryStruct? val) => _geometry = val;

  void updateGeometry(Function(GeometryStruct) updateFn) {
    updateFn(_geometry ??= GeometryStruct());
  }

  bool hasGeometry() => _geometry != null;

  static FeaturesStruct fromMap(Map<String, dynamic> data) => FeaturesStruct(
        type: data['type'] as String?,
        properties: data['properties'] is PropertiesStruct
            ? data['properties']
            : PropertiesStruct.maybeFromMap(data['properties']),
        geometry: data['geometry'] is GeometryStruct
            ? data['geometry']
            : GeometryStruct.maybeFromMap(data['geometry']),
      );

  static FeaturesStruct? maybeFromMap(dynamic data) =>
      data is Map ? FeaturesStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'type': _type,
        'properties': _properties?.toMap(),
        'geometry': _geometry?.toMap(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'type': serializeParam(
          _type,
          ParamType.String,
        ),
        'properties': serializeParam(
          _properties,
          ParamType.DataStruct,
        ),
        'geometry': serializeParam(
          _geometry,
          ParamType.DataStruct,
        ),
      }.withoutNulls;

  static FeaturesStruct fromSerializableMap(Map<String, dynamic> data) =>
      FeaturesStruct(
        type: deserializeParam(
          data['type'],
          ParamType.String,
          false,
        ),
        properties: deserializeStructParam(
          data['properties'],
          ParamType.DataStruct,
          false,
          structBuilder: PropertiesStruct.fromSerializableMap,
        ),
        geometry: deserializeStructParam(
          data['geometry'],
          ParamType.DataStruct,
          false,
          structBuilder: GeometryStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'FeaturesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is FeaturesStruct &&
        type == other.type &&
        properties == other.properties &&
        geometry == other.geometry;
  }

  @override
  int get hashCode => const ListEquality().hash([type, properties, geometry]);
}

FeaturesStruct createFeaturesStruct({
  String? type,
  PropertiesStruct? properties,
  GeometryStruct? geometry,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    FeaturesStruct(
      type: type,
      properties: properties ?? (clearUnsetFields ? PropertiesStruct() : null),
      geometry: geometry ?? (clearUnsetFields ? GeometryStruct() : null),
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

FeaturesStruct? updateFeaturesStruct(
  FeaturesStruct? features, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    features
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addFeaturesStructData(
  Map<String, dynamic> firestoreData,
  FeaturesStruct? features,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (features == null) {
    return;
  }
  if (features.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && features.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final featuresData = getFeaturesFirestoreData(features, forFieldValue);
  final nestedData = featuresData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = features.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getFeaturesFirestoreData(
  FeaturesStruct? features, [
  bool forFieldValue = false,
]) {
  if (features == null) {
    return {};
  }
  final firestoreData = mapToFirestore(features.toMap());

  // Handle nested data for "properties" field.
  addPropertiesStructData(
    firestoreData,
    features.hasProperties() ? features.properties : null,
    'properties',
    forFieldValue,
  );

  // Handle nested data for "geometry" field.
  addGeometryStructData(
    firestoreData,
    features.hasGeometry() ? features.geometry : null,
    'geometry',
    forFieldValue,
  );

  // Add any Firestore field values
  features.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getFeaturesListFirestoreData(
  List<FeaturesStruct>? featuress,
) =>
    featuress?.map((e) => getFeaturesFirestoreData(e, true)).toList() ?? [];
