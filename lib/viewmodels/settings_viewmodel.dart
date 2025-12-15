import 'package:flutter/foundation.dart';

class SettingsViewModel extends ChangeNotifier {
  bool _isCrudoMode = false;

  bool get isCrudoMode => _isCrudoMode;

  void toggleCrudoMode() {
    _isCrudoMode = !_isCrudoMode;
    notifyListeners();
  }
}