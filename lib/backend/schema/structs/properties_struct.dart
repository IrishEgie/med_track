// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PropertiesStruct extends FFFirebaseStruct {
  PropertiesStruct({
    String? country,
    String? countryCode,
    String? region,
    String? state,
    String? city,
    String? postcode,
    String? street,
    double? lon,
    double? lat,
    String? formatted,
    String? addressLine1,
    String? addressLine2,
    List<String>? categories,
    List<String>? details,
    DatasourceStruct? datasource,
    int? distance,
    String? placeId,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _country = country,
        _countryCode = countryCode,
        _region = region,
        _state = state,
        _city = city,
        _postcode = postcode,
        _street = street,
        _lon = lon,
        _lat = lat,
        _formatted = formatted,
        _addressLine1 = addressLine1,
        _addressLine2 = addressLine2,
        _categories = categories,
        _details = details,
        _datasource = datasource,
        _distance = distance,
        _placeId = placeId,
        super(firestoreUtilData);

  // "country" field.
  String? _country;
  String get country => _country ?? '';
  set country(String? val) => _country = val;

  bool hasCountry() => _country != null;

  // "country_code" field.
  String? _countryCode;
  String get countryCode => _countryCode ?? '';
  set countryCode(String? val) => _countryCode = val;

  bool hasCountryCode() => _countryCode != null;

  // "region" field.
  String? _region;
  String get region => _region ?? '';
  set region(String? val) => _region = val;

  bool hasRegion() => _region != null;

  // "state" field.
  String? _state;
  String get state => _state ?? '';
  set state(String? val) => _state = val;

  bool hasState() => _state != null;

  // "city" field.
  String? _city;
  String get city => _city ?? '';
  set city(String? val) => _city = val;

  bool hasCity() => _city != null;

  // "postcode" field.
  String? _postcode;
  String get postcode => _postcode ?? '';
  set postcode(String? val) => _postcode = val;

  bool hasPostcode() => _postcode != null;

  // "street" field.
  String? _street;
  String get street => _street ?? '';
  set street(String? val) => _street = val;

  bool hasStreet() => _street != null;

  // "lon" field.
  double? _lon;
  double get lon => _lon ?? 0.0;
  set lon(double? val) => _lon = val;

  void incrementLon(double amount) => lon = lon + amount;

  bool hasLon() => _lon != null;

  // "lat" field.
  double? _lat;
  double get lat => _lat ?? 0.0;
  set lat(double? val) => _lat = val;

  void incrementLat(double amount) => lat = lat + amount;

  bool hasLat() => _lat != null;

  // "formatted" field.
  String? _formatted;
  String get formatted => _formatted ?? '';
  set formatted(String? val) => _formatted = val;

  bool hasFormatted() => _formatted != null;

  // "address_line1" field.
  String? _addressLine1;
  String get addressLine1 => _addressLine1 ?? '';
  set addressLine1(String? val) => _addressLine1 = val;

  bool hasAddressLine1() => _addressLine1 != null;

  // "address_line2" field.
  String? _addressLine2;
  String get addressLine2 => _addressLine2 ?? '';
  set addressLine2(String? val) => _addressLine2 = val;

  bool hasAddressLine2() => _addressLine2 != null;

  // "categories" field.
  List<String>? _categories;
  List<String> get categories => _categories ?? const [];
  set categories(List<String>? val) => _categories = val;

  void updateCategories(Function(List<String>) updateFn) {
    updateFn(_categories ??= []);
  }

  bool hasCategories() => _categories != null;

  // "details" field.
  List<String>? _details;
  List<String> get details => _details ?? const [];
  set details(List<String>? val) => _details = val;

  void updateDetails(Function(List<String>) updateFn) {
    updateFn(_details ??= []);
  }

  bool hasDetails() => _details != null;

  // "datasource" field.
  DatasourceStruct? _datasource;
  DatasourceStruct get datasource => _datasource ?? DatasourceStruct();
  set datasource(DatasourceStruct? val) => _datasource = val;

  void updateDatasource(Function(DatasourceStruct) updateFn) {
    updateFn(_datasource ??= DatasourceStruct());
  }

  bool hasDatasource() => _datasource != null;

  // "distance" field.
  int? _distance;
  int get distance => _distance ?? 0;
  set distance(int? val) => _distance = val;

  void incrementDistance(int amount) => distance = distance + amount;

  bool hasDistance() => _distance != null;

  // "place_id" field.
  String? _placeId;
  String get placeId => _placeId ?? '';
  set placeId(String? val) => _placeId = val;

  bool hasPlaceId() => _placeId != null;

  static PropertiesStruct fromMap(Map<String, dynamic> data) =>
      PropertiesStruct(
        country: data['country'] as String?,
        countryCode: data['country_code'] as String?,
        region: data['region'] as String?,
        state: data['state'] as String?,
        city: data['city'] as String?,
        postcode: data['postcode'] as String?,
        street: data['street'] as String?,
        lon: castToType<double>(data['lon']),
        lat: castToType<double>(data['lat']),
        formatted: data['formatted'] as String?,
        addressLine1: data['address_line1'] as String?,
        addressLine2: data['address_line2'] as String?,
        categories: getDataList(data['categories']),
        details: getDataList(data['details']),
        datasource: data['datasource'] is DatasourceStruct
            ? data['datasource']
            : DatasourceStruct.maybeFromMap(data['datasource']),
        distance: castToType<int>(data['distance']),
        placeId: data['place_id'] as String?,
      );

  static PropertiesStruct? maybeFromMap(dynamic data) => data is Map
      ? PropertiesStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'country': _country,
        'country_code': _countryCode,
        'region': _region,
        'state': _state,
        'city': _city,
        'postcode': _postcode,
        'street': _street,
        'lon': _lon,
        'lat': _lat,
        'formatted': _formatted,
        'address_line1': _addressLine1,
        'address_line2': _addressLine2,
        'categories': _categories,
        'details': _details,
        'datasource': _datasource?.toMap(),
        'distance': _distance,
        'place_id': _placeId,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'country': serializeParam(
          _country,
          ParamType.String,
        ),
        'country_code': serializeParam(
          _countryCode,
          ParamType.String,
        ),
        'region': serializeParam(
          _region,
          ParamType.String,
        ),
        'state': serializeParam(
          _state,
          ParamType.String,
        ),
        'city': serializeParam(
          _city,
          ParamType.String,
        ),
        'postcode': serializeParam(
          _postcode,
          ParamType.String,
        ),
        'street': serializeParam(
          _street,
          ParamType.String,
        ),
        'lon': serializeParam(
          _lon,
          ParamType.double,
        ),
        'lat': serializeParam(
          _lat,
          ParamType.double,
        ),
        'formatted': serializeParam(
          _formatted,
          ParamType.String,
        ),
        'address_line1': serializeParam(
          _addressLine1,
          ParamType.String,
        ),
        'address_line2': serializeParam(
          _addressLine2,
          ParamType.String,
        ),
        'categories': serializeParam(
          _categories,
          ParamType.String,
          isList: true,
        ),
        'details': serializeParam(
          _details,
          ParamType.String,
          isList: true,
        ),
        'datasource': serializeParam(
          _datasource,
          ParamType.DataStruct,
        ),
        'distance': serializeParam(
          _distance,
          ParamType.int,
        ),
        'place_id': serializeParam(
          _placeId,
          ParamType.String,
        ),
      }.withoutNulls;

  static PropertiesStruct fromSerializableMap(Map<String, dynamic> data) =>
      PropertiesStruct(
        country: deserializeParam(
          data['country'],
          ParamType.String,
          false,
        ),
        countryCode: deserializeParam(
          data['country_code'],
          ParamType.String,
          false,
        ),
        region: deserializeParam(
          data['region'],
          ParamType.String,
          false,
        ),
        state: deserializeParam(
          data['state'],
          ParamType.String,
          false,
        ),
        city: deserializeParam(
          data['city'],
          ParamType.String,
          false,
        ),
        postcode: deserializeParam(
          data['postcode'],
          ParamType.String,
          false,
        ),
        street: deserializeParam(
          data['street'],
          ParamType.String,
          false,
        ),
        lon: deserializeParam(
          data['lon'],
          ParamType.double,
          false,
        ),
        lat: deserializeParam(
          data['lat'],
          ParamType.double,
          false,
        ),
        formatted: deserializeParam(
          data['formatted'],
          ParamType.String,
          false,
        ),
        addressLine1: deserializeParam(
          data['address_line1'],
          ParamType.String,
          false,
        ),
        addressLine2: deserializeParam(
          data['address_line2'],
          ParamType.String,
          false,
        ),
        categories: deserializeParam<String>(
          data['categories'],
          ParamType.String,
          true,
        ),
        details: deserializeParam<String>(
          data['details'],
          ParamType.String,
          true,
        ),
        datasource: deserializeStructParam(
          data['datasource'],
          ParamType.DataStruct,
          false,
          structBuilder: DatasourceStruct.fromSerializableMap,
        ),
        distance: deserializeParam(
          data['distance'],
          ParamType.int,
          false,
        ),
        placeId: deserializeParam(
          data['place_id'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'PropertiesStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is PropertiesStruct &&
        country == other.country &&
        countryCode == other.countryCode &&
        region == other.region &&
        state == other.state &&
        city == other.city &&
        postcode == other.postcode &&
        street == other.street &&
        lon == other.lon &&
        lat == other.lat &&
        formatted == other.formatted &&
        addressLine1 == other.addressLine1 &&
        addressLine2 == other.addressLine2 &&
        listEquality.equals(categories, other.categories) &&
        listEquality.equals(details, other.details) &&
        datasource == other.datasource &&
        distance == other.distance &&
        placeId == other.placeId;
  }

  @override
  int get hashCode => const ListEquality().hash([
        country,
        countryCode,
        region,
        state,
        city,
        postcode,
        street,
        lon,
        lat,
        formatted,
        addressLine1,
        addressLine2,
        categories,
        details,
        datasource,
        distance,
        placeId
      ]);
}

PropertiesStruct createPropertiesStruct({
  String? country,
  String? countryCode,
  String? region,
  String? state,
  String? city,
  String? postcode,
  String? street,
  double? lon,
  double? lat,
  String? formatted,
  String? addressLine1,
  String? addressLine2,
  DatasourceStruct? datasource,
  int? distance,
  String? placeId,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    PropertiesStruct(
      country: country,
      countryCode: countryCode,
      region: region,
      state: state,
      city: city,
      postcode: postcode,
      street: street,
      lon: lon,
      lat: lat,
      formatted: formatted,
      addressLine1: addressLine1,
      addressLine2: addressLine2,
      datasource: datasource ?? (clearUnsetFields ? DatasourceStruct() : null),
      distance: distance,
      placeId: placeId,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

PropertiesStruct? updatePropertiesStruct(
  PropertiesStruct? properties, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    properties
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addPropertiesStructData(
  Map<String, dynamic> firestoreData,
  PropertiesStruct? properties,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (properties == null) {
    return;
  }
  if (properties.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && properties.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final propertiesData = getPropertiesFirestoreData(properties, forFieldValue);
  final nestedData = propertiesData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = properties.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getPropertiesFirestoreData(
  PropertiesStruct? properties, [
  bool forFieldValue = false,
]) {
  if (properties == null) {
    return {};
  }
  final firestoreData = mapToFirestore(properties.toMap());

  // Handle nested data for "datasource" field.
  addDatasourceStructData(
    firestoreData,
    properties.hasDatasource() ? properties.datasource : null,
    'datasource',
    forFieldValue,
  );

  // Add any Firestore field values
  properties.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getPropertiesListFirestoreData(
  List<PropertiesStruct>? propertiess,
) =>
    propertiess?.map((e) => getPropertiesFirestoreData(e, true)).toList() ?? [];
