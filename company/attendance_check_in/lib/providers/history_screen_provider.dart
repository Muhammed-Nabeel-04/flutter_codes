import 'package:attendance_check_in/model/data_model.dart';
import 'package:material_ui/material_ui.dart';

class HistoryScreenProvider extends ChangeNotifier{


  // List<DataModel> get records => ;

 List<DataModel>records = [];

 void getData(List<DataModel>data){
    records = data;
    notifyListeners();
 }


  static const lateAfter = 9 * 60 + 30;

  bool isLate(DataModel r) =>
      r.checkin.hour * 60 + r.checkin.minute > lateAfter;

  List<DataModel> forMonth(DateTime m, 
  // List<DataModel> records 
  ) => records.where((r) {
    final d = DateTime.parse(r.date);
    return d.year == m.year && d.month == m.month;
  }).toList();


  List<DataModel> forDay(DateTime day){
    return records.where((d) 
    {final wantDay = DateTime.parse(d.date);
    return wantDay.year == day.year && wantDay.month == day.month && wantDay.day == day.day;
    }).toList();
  }

  int presentDays(DateTime m) => forMonth(m).map((r) => r.date)
  // .toSet()
  .length;

  int lateDays(DateTime m) =>
      forMonth(m).where(isLate).map((r) => r.date)
      // .toSet()
      .length;

  Duration totalWorked(DateTime m) =>
      forMonth(m)
          .fold((Duration.zero), (sum, r) => sum + (r.worked ?? Duration.zero));

  String fmt(Duration d) => '${d.inHours}h ${d.inMinutes % 60}m ${d.inSeconds % 60}s';

    
   Widget stat(String label, String value) => Column(
    children: [
      Text(
        value,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
      Text(label),
    ],
  );
}

