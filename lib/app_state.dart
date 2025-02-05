import 'package:flutter/material.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/api_requests/api_manager.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:csv/csv.dart';
import 'package:synchronized/synchronized.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    secureStorage = FlutterSecureStorage();
    await _safeInitAsync(() async {
      _newSetup = await secureStorage.getBool('ff_newSetup') ?? _newSetup;
    });
    await _safeInitAsync(() async {
      _sysLang = await secureStorage.getString('ff_sysLang') ?? _sysLang;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late FlutterSecureStorage secureStorage;

  bool _newSetup = true;
  bool get newSetup => _newSetup;
  set newSetup(bool value) {
    _newSetup = value;
    secureStorage.setBool('ff_newSetup', value);
  }

  void deleteNewSetup() {
    secureStorage.delete(key: 'ff_newSetup');
  }

  String _sysLang = 'English';
  String get sysLang => _sysLang;
  set sysLang(String value) {
    _sysLang = value;
    secureStorage.setString('ff_sysLang', value);
  }

  void deleteSysLang() {
    secureStorage.delete(key: 'ff_sysLang');
  }

  String _sysTheme = 'System';
  String get sysTheme => _sysTheme;
  set sysTheme(String value) {
    _sysTheme = value;
  }

  List<double> _Intervals = [1.0, 1.5, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0, 8.0, 9.0];
  List<double> get Intervals => _Intervals;
  set Intervals(List<double> value) {
    _Intervals = value;
  }

  void addToIntervals(double value) {
    Intervals.add(value);
  }

  void removeFromIntervals(double value) {
    Intervals.remove(value);
  }

  void removeAtIndexFromIntervals(int index) {
    Intervals.removeAt(index);
  }

  void updateIntervalsAtIndex(
    int index,
    double Function(double) updateFn,
  ) {
    Intervals[index] = updateFn(_Intervals[index]);
  }

  void insertAtIndexInIntervals(int index, double value) {
    Intervals.insert(index, value);
  }

  bool _editContact = false;
  bool get editContact => _editContact;
  set editContact(bool value) {
    _editContact = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}

extension FlutterSecureStorageExtensions on FlutterSecureStorage {
  static final _lock = Lock();

  Future<void> writeSync({required String key, String? value}) async =>
      await _lock.synchronized(() async {
        await write(key: key, value: value);
      });

  void remove(String key) => delete(key: key);

  Future<String?> getString(String key) async => await read(key: key);
  Future<void> setString(String key, String value) async =>
      await writeSync(key: key, value: value);

  Future<bool?> getBool(String key) async => (await read(key: key)) == 'true';
  Future<void> setBool(String key, bool value) async =>
      await writeSync(key: key, value: value.toString());

  Future<int?> getInt(String key) async =>
      int.tryParse(await read(key: key) ?? '');
  Future<void> setInt(String key, int value) async =>
      await writeSync(key: key, value: value.toString());

  Future<double?> getDouble(String key) async =>
      double.tryParse(await read(key: key) ?? '');
  Future<void> setDouble(String key, double value) async =>
      await writeSync(key: key, value: value.toString());

  Future<List<String>?> getStringList(String key) async =>
      await read(key: key).then((result) {
        if (result == null || result.isEmpty) {
          return null;
        }
        return CsvToListConverter()
            .convert(result)
            .first
            .map((e) => e.toString())
            .toList();
      });
  Future<void> setStringList(String key, List<String> value) async =>
      await writeSync(key: key, value: ListToCsvConverter().convert([value]));
}
