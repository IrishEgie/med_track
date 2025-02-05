// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class GeoApifyPlacesStruct extends FFFirebaseStruct {
  GeoApifyPlacesStruct({
    String? type,
    List<FeaturesStruct>? features,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _type = type,
        _features = features,
        super(firestoreUtilData);

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  set type(String? val) => _type = val;

  bool hasType() => _type != null;

  // "features" field.
  List<FeaturesStruct>? _features;
  List<FeaturesStruct> get features => _features ?? const [];
  set features(List<FeaturesStruct>? val) => _features = val;

  void updateFeatures(Function(List<FeaturesStruct>) updateFn) {
    updateFn(_features ??= []);
  }

  bool hasFeatures() => _features != null;

  static GeoApifyPlacesStruct fromMap(Map<String, dynamic> data) =>
      GeoApifyPlacesStruct(
        type: data['type'] as String?,
        features: getStructList(
          data['features'],
          FeaturesStruct.fromMap,
        ),
      );

  static GeoApifyPlacesStruct? maybeFromMap(dynamic data) => data is Map
      ? GeoApifyPlacesStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'type': _type,
        'features': _features?.map((e) => e.toMap()).toList(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'type': serializeParam(
          _type,
          ParamType.String,
        ),
        'features': serializeParam(
          _features,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static GeoApifyPlacesStruct fromSerializableMap(Map<String, dynamic> data) =>
      GeoApifyPlacesStruct(
        type: deserializeParam(
          data['type'],
          ParamType.String,
          false,
        ),
        features: deserializeStructParam<FeaturesStruct>(
          data['features'],
          ParamType.DataStruct,
          true,
          structBuilder: FeaturesStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'GeoApifyPlacesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is GeoApifyPlacesStruct &&
        type == other.type &&
        listEquality.equals(features, other.features);
  }

  @override
  int get hashCode => const ListEquality().hash([type, features]);
}

GeoApifyPlacesStruct createGeoApifyPlacesStruct({
  String? type,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    GeoApifyPlacesStruct(
      type: type,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

GeoApifyPlacesStruct? updateGeoApifyPlacesStruct(
  GeoApifyPlacesStruct? geoApifyPlaces, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    geoApifyPlaces
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addGeoApifyPlacesStructData(
  Map<String, dynamic> firestoreData,
  GeoApifyPlacesStruct? geoApifyPlaces,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (geoApifyPlaces == null) {
    return;
  }
  if (geoApifyPlaces.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && geoApifyPlaces.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final geoApifyPlacesData =
      getGeoApifyPlacesFirestoreData(geoApifyPlaces, forFieldValue);
  final nestedData =
      geoApifyPlacesData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = geoApifyPlaces.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getGeoApifyPlacesFirestoreData(
  GeoApifyPlacesStruct? geoApifyPlaces, [
  bool forFieldValue = false,
]) {
  if (geoApifyPlaces == null) {
    return {};
  }
  final firestoreData = mapToFirestore(geoApifyPlaces.toMap());

  // Add any Firestore field values
  geoApifyPlaces.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getGeoApifyPlacesListFirestoreData(
  List<GeoApifyPlacesStruct>? geoApifyPlacess,
) =>
    geoApifyPlacess
        ?.map((e) => getGeoApifyPlacesFirestoreData(e, true))
        .toList() ??
    [];
