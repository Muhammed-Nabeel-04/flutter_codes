import 'dart:async';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class HomeProvider extends ChangeNotifier {
  Timer? timer;
  DateTime timeNow = DateTime.now();

  void startClock() {
    timer?.cancel();
    timeNow = DateTime.now();
    timer = Timer.periodic(Duration(seconds: 1), (_) {
      timeNow = DateTime.now();
      notifyListeners();
    });
  }

  String get formattedTime => DateFormat('hh:mm:ss a').format(timeNow);
  String get fomattedDate => DateFormat('EEE, d MMM yyyy').format(timeNow);

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }





  
}
