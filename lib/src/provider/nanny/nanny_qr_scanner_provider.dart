import 'package:flutter/widgets.dart';

class NannyQrScanProvider extends ChangeNotifier {
  bool isScanned = false;
  changeScanStatus(bool status) {
    isScanned = status;
    notifyListeners();
  }
}
