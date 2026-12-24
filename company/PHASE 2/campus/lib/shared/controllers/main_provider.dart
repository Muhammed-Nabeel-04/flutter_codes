import 'package:flutter/widgets.dart';

class MainProvider extends ChangeNotifier{
  bool notification = false;

  void notificationToggle(bool value){
    notification = value;
    notifyListeners();
  }
  
}