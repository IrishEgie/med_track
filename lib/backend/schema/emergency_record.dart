import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EmergencyRecord extends FirestoreRecord {
  EmergencyRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "number" field.
  String? _number;
  String get number => _number ?? '';
  bool hasNumber() => _number != null;

  // "user_id" field.
  DocumentReference? _userId;
  DocumentReference? get userId => _userId;
  bool hasUserId() => _userId != null;

  // "contact_image" field.
  String? _contactImage;
  String get contactImage => _contactImage ?? '';
  bool hasContactImage() => _contactImage != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _number = snapshotData['number'] as String?;
    _userId = snapshotData['user_id'] as DocumentReference?;
    _contactImage = snapshotData['contact_image'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('emergency');

  static Stream<EmergencyRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EmergencyRecord.fromSnapshot(s));

  static Future<EmergencyRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EmergencyRecord.fromSnapshot(s));

  static EmergencyRecord fromSnapshot(DocumentSnapshot snapshot) =>
      EmergencyRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EmergencyRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EmergencyRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EmergencyRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EmergencyRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createEmergencyRecordData({
  String? name,
  String? number,
  DocumentReference? userId,
  String? contactImage,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'number': number,
      'user_id': userId,
      'contact_image': contactImage,
    }.withoutNulls,
  );

  return firestoreData;
}

class EmergencyRecordDocumentEquality implements Equality<EmergencyRecord> {
  const EmergencyRecordDocumentEquality();

  @override
  bool equals(EmergencyRecord? e1, EmergencyRecord? e2) {
    return e1?.name == e2?.name &&
        e1?.number == e2?.number &&
        e1?.userId == e2?.userId &&
        e1?.contactImage == e2?.contactImage;
  }

  @override
  int hash(EmergencyRecord? e) => const ListEquality()
      .hash([e?.name, e?.number, e?.userId, e?.contactImage]);

  @override
  bool isValidKey(Object? o) => o is EmergencyRecord;
}
