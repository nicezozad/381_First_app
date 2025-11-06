import 'package:flutter/material.dart';

class FormModel extends ChangeNotifier {
  bool _isMember = false;
  bool _isAllYouCanEat = false;
  int _noodleType = 0;
  int _drinkType = 0;

  get isMember => this._isMember;
  set isMember(value) {
    this._isMember = value;
    notifyListeners();
  }

  get isAllYouCanEat => this._isAllYouCanEat;
  set isAllYouCanEat(value) {
    this._isAllYouCanEat = value;
    notifyListeners();
  }

  get noodleType => this._noodleType;
  set noodleType(value) {
    this._noodleType = value;
    notifyListeners();
  }

  get drinkType => this._drinkType;
  set drinkType(value) {
    this._drinkType = value;
    notifyListeners();
  }
}
