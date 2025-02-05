import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MedicationRecord extends FirestoreRecord {
  MedicationRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "dosage" field.
  int? _dosage;
  int get dosage => _dosage ?? 0;
  bool hasDosage() => _dosage != null;

  // "unit" field.
  String? _unit;
  String get unit => _unit ?? '';
  bool hasUnit() => _unit != null;

  // "start_time" field.
  DateTime? _startTime;
  DateTime? get startTime => _startTime;
  bool hasStartTime() => _startTime != null;

  // "frequency" field.
  String? _frequency;
  String get frequency => _frequency ?? '';
  bool hasFrequency() => _frequency != null;

  // "interval_hours" field.
  double? _intervalHours;
  double get intervalHours => _intervalHours ?? 0.0;
  bool hasIntervalHours() => _intervalHours != null;

  // "end_time" field.
  DateTime? _endTime;
  DateTime? get endTime => _endTime;
  bool hasEndTime() => _endTime != null;

  // "isComplete" field.
  bool? _isComplete;
  bool get isComplete => _isComplete ?? false;
  bool hasIsComplete() => _isComplete != null;

  // "user_id" field.
  DocumentReference? _userId;
  DocumentReference? get userId => _userId;
  bool hasUserId() => _userId != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _dosage = castToType<int>(snapshotData['dosage']);
    _unit = snapshotData['unit'] as String?;
    _startTime = snapshotData['start_time'] as DateTime?;
    _frequency = snapshotData['frequency'] as String?;
    _intervalHours = castToType<double>(snapshotData['interval_hours']);
    _endTime = snapshotData['end_time'] as DateTime?;
    _isComplete = snapshotData['isComplete'] as bool?;
    _userId = snapshotData['user_id'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('medication');

  static Stream<MedicationRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MedicationRecord.fromSnapshot(s));

  static Future<MedicationRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MedicationRecord.fromSnapshot(s));

  static MedicationRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MedicationRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MedicationRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MedicationRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MedicationRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MedicationRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMedicationRecordData({
  String? name,
  int? dosage,
  String? unit,
  DateTime? startTime,
  String? frequency,
  double? intervalHours,
  DateTime? endTime,
  bool? isComplete,
  DocumentReference? userId,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'dosage': dosage,
      'unit': unit,
      'start_time': startTime,
      'frequency': frequency,
      'interval_hours': intervalHours,
      'end_time': endTime,
      'isComplete': isComplete,
      'user_id': userId,
    }.withoutNulls,
  );

  return firestoreData;
}

class MedicationRecordDocumentEquality implements Equality<MedicationRecord> {
  const MedicationRecordDocumentEquality();

  @override
  bool equals(MedicationRecord? e1, MedicationRecord? e2) {
    return e1?.name == e2?.name &&
        e1?.dosage == e2?.dosage &&
        e1?.unit == e2?.unit &&
        e1?.startTime == e2?.startTime &&
        e1?.frequency == e2?.frequency &&
        e1?.intervalHours == e2?.intervalHours &&
        e1?.endTime == e2?.endTime &&
        e1?.isComplete == e2?.isComplete &&
        e1?.userId == e2?.userId;
  }

  @override
  int hash(MedicationRecord? e) => const ListEquality().hash([
        e?.name,
        e?.dosage,
        e?.unit,
        e?.startTime,
        e?.frequency,
        e?.intervalHours,
        e?.endTime,
        e?.isComplete,
        e?.userId
      ]);

  @override
  bool isValidKey(Object? o) => o is MedicationRecord;
}
