import 'package:campus/features/Home/data/models/model.dart';
import 'package:campus/features/Home/presentation/screens/add_class_screen.dart';

class HomeLocalData {
    List<DashboardGridModel> parent = [
    DashboardGridModel(
      text: 'Child Progress',
      image: 'assets/icons/progress.png',
    ),
    DashboardGridModel(
      text: 'Announcements',
      image: 'assets/icons/announcmets.png',
    ),
  ];
  List<DashboardGridModel> teacher = [
    DashboardGridModel(
      text: 'Attendance',
      image: 'assets/icons/attendance.png',
    ),
    DashboardGridModel(
      text: 'Assignments',
      image: 'assets/icons/assignments.png',
    ),
    DashboardGridModel(text: 'Marks', image: 'assets/icons/marks.png'),
    DashboardGridModel(text: 'Class', image: 'assets/icons/class.png', onTap: AddClassScreen())
  ];
  List<DashboardGridModel> student = [
    DashboardGridModel(text: 'Timetable', image: 'assets/icons/timetable.png'),
    DashboardGridModel(
      text: 'Assignments',
      image: 'assets/icons/assignments.png',
    ),
    DashboardGridModel(text: 'Marks', image: 'assets/icons/marks.png'),
  ];

}