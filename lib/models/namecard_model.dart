import 'package:flutter/material.dart';

class NamecardModel extends ChangeNotifier {
  String? _Card1;
  String? _Card2;
  get Card1 => _Card1;

  set Card1(value) {
    _Card1 = value;
    notifyListeners();
  }

  get Card2 => this._Card2;

  set Card2(value) {
    _Card2 = value;
    notifyListeners();
  }
}
