import 'package:material_ui/material_ui.dart';

class FormListProvider extends ChangeNotifier {
  Color textColor(String typeofLeave) {
    if (typeofLeave == "Casual") {
      return Colors.black;
    } else if (typeofLeave == "Sick") {
      return Colors.red;
    } else {
      return Colors.blue;
    }
  }

  double countLeaveDays(DateTimeRange dateRange, bool halfDay) {
    int days = 0;

    for (
      var d = dateRange.start;
      !d.isAfter(dateRange.end);
      d = DateTime(d.year, d.month, d.day + 1)
    ) {
      if (d.weekday != DateTime.saturday && d.weekday != DateTime.sunday) {
        days++;
      }
    }
    // if (halfDay) return days/2;
    if (halfDay && days == 1) return 0.5;
    return days.toDouble();
  }

  Icon selectIcon(String status) {
    if (status == 'pending') {
      return Icon(Icons.access_time, color: Colors.black);
    } else if (status == 'Approve') {
      return Icon(Icons.check, color: Colors.green);
    } else {
      return Icon(Icons.close, color: Colors.red);
    }
  }
}
