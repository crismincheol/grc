import 'package:flutter/material.dart';
import 'package:grc/services/app.service.dart';
import 'package:provider/provider.dart';

class AppState extends ChangeNotifier {
  static AppState get of => Provider.of<AppState>(AppService.instance.context, listen: false);

  int homeIndex = 0;
  updateHomeIndx(int index) {
    homeIndex = index;
    notifyListeners();
  }
}
