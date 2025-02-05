// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DatasourceStruct extends FFFirebaseStruct {
  DatasourceStruct({
    String? sourcename,
    String? attribution,
    String? license,
    String? url,
    RawStruct? raw,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _sourcename = sourcename,
        _attribution = attribution,
        _license = license,
        _url = url,
        _raw = raw,
        super(firestoreUtilData);

  // "sourcename" field.
  String? _sourcename;
  String get sourcename => _sourcename ?? '';
  set sourcename(String? val) => _sourcename = val;

  bool hasSourcename() => _sourcename != null;

  // "attribution" field.
  String? _attribution;
  String get attribution => _attribution ?? '';
  set attribution(String? val) => _attribution = val;

  bool hasAttribution() => _attribution != null;

  // "license" field.
  String? _license;
  String get license => _license ?? '';
  set license(String? val) => _license = val;

  bool hasLicense() => _license != null;

  // "url" field.
  String? _url;
  String get url => _url ?? '';
  set url(String? val) => _url = val;

  bool hasUrl() => _url != null;

  // "raw" field.
  RawStruct? _raw;
  RawStruct get raw => _raw ?? RawStruct();
  set raw(RawStruct? val) => _raw = val;

  void updateRaw(Function(RawStruct) updateFn) {
    updateFn(_raw ??= RawStruct());
  }

  bool hasRaw() => _raw != null;

  static DatasourceStruct fromMap(Map<String, dynamic> data) =>
      DatasourceStruct(
        sourcename: data['sourcename'] as String?,
        attribution: data['attribution'] as String?,
        license: data['license'] as String?,
        url: data['url'] as String?,
        raw: data['raw'] is RawStruct
            ? data['raw']
            : RawStruct.maybeFromMap(data['raw']),
      );

  static DatasourceStruct? maybeFromMap(dynamic data) => data is Map
      ? DatasourceStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'sourcename': _sourcename,
        'attribution': _attribution,
        'license': _license,
        'url': _url,
        'raw': _raw?.toMap(),
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'sourcename': serializeParam(
          _sourcename,
          ParamType.String,
        ),
        'attribution': serializeParam(
          _attribution,
          ParamType.String,
        ),
        'license': serializeParam(
          _license,
          ParamType.String,
        ),
        'url': serializeParam(
          _url,
          ParamType.String,
        ),
        'raw': serializeParam(
          _raw,
          ParamType.DataStruct,
        ),
      }.withoutNulls;

  static DatasourceStruct fromSerializableMap(Map<String, dynamic> data) =>
      DatasourceStruct(
        sourcename: deserializeParam(
          data['sourcename'],
          ParamType.String,
          false,
        ),
        attribution: deserializeParam(
          data['attribution'],
          ParamType.String,
          false,
        ),
        license: deserializeParam(
          data['license'],
          ParamType.String,
          false,
        ),
        url: deserializeParam(
          data['url'],
          ParamType.String,
          false,
        ),
        raw: deserializeStructParam(
          data['raw'],
          ParamType.DataStruct,
          false,
          structBuilder: RawStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'DatasourceStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DatasourceStruct &&
        sourcename == other.sourcename &&
        attribution == other.attribution &&
        license == other.license &&
        url == other.url &&
        raw == other.raw;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([sourcename, attribution, license, url, raw]);
}

DatasourceStruct createDatasourceStruct({
  String? sourcename,
  String? attribution,
  String? license,
  String? url,
  RawStruct? raw,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    DatasourceStruct(
      sourcename: sourcename,
      attribution: attribution,
      license: license,
      url: url,
      raw: raw ?? (clearUnsetFields ? RawStruct() : null),
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

DatasourceStruct? updateDatasourceStruct(
  DatasourceStruct? datasource, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    datasource
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addDatasourceStructData(
  Map<String, dynamic> firestoreData,
  DatasourceStruct? datasource,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (datasource == null) {
    return;
  }
  if (datasource.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && datasource.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final datasourceData = getDatasourceFirestoreData(datasource, forFieldValue);
  final nestedData = datasourceData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = datasource.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getDatasourceFirestoreData(
  DatasourceStruct? datasource, [
  bool forFieldValue = false,
]) {
  if (datasource == null) {
    return {};
  }
  final firestoreData = mapToFirestore(datasource.toMap());

  // Handle nested data for "raw" field.
  addRawStructData(
    firestoreData,
    datasource.hasRaw() ? datasource.raw : null,
    'raw',
    forFieldValue,
  );

  // Add any Firestore field values
  datasource.firestoreUtilData.fieldValues
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getDatasourceListFirestoreData(
  List<DatasourceStruct>? datasources,
) =>
    datasources?.map((e) => getDatasourceFirestoreData(e, true)).toList() ?? [];
