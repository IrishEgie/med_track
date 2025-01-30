import 'package:flutter/material.dart';
import '/backend/backend.dart';
import 'package:shared_preferences/shared_preferences.dart';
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
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _newSetup = prefs.getBool('ff_newSetup') ?? _newSetup;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  bool _newSetup = true;
  bool get newSetup => _newSetup;
  set newSetup(bool value) {
    _newSetup = value;
    prefs.setBool('ff_newSetup', value);
    debugLogAppState(this);
  }

  Map<String, DebugDataField> toDebugSerializableMap() => {
        'newSetup': debugSerializeParam(
          newSetup,
          ParamType.bool,
          link:
              'https://app.flutterflow.io/project/med-track-k207uy?tab=appValues&appValuesTab=state',
          searchReference:
              'reference=ChoKFAoIbmV3U2V0dXASCGRkemRmNDFvcgIIBVoIbmV3U2V0dXA=',
          name: 'bool',
          nullable: false,
        )
      };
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
