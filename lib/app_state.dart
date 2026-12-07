import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _paypalToken = '';
  String get paypalToken => _paypalToken;
  set paypalToken(String value) {
    _paypalToken = value;
  }

  String _paypalOrderId = '';
  String get paypalOrderId => _paypalOrderId;
  set paypalOrderId(String value) {
    _paypalOrderId = value;
  }
}
