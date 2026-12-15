import 'dart:io';
import 'package:attendance_check_in/DataBase/attendance_db.dart';
import 'package:attendance_check_in/model/data_model.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';

class SelfieProvider extends ChangeNotifier {
  final picker = ImagePicker();
  File? selfie;

  Future<void> takeSelfie() async {
    final x = await picker.pickImage(
      source: ImageSource.camera,
      preferredCameraDevice: CameraDevice.front,
      imageQuality: 70,
      maxWidth: 800,
    );

    if (x == null) return;
    selfie = File(x.path);
    notifyListeners();
  }

  Future<String> saveSelfie() async {
    final dir = await getApplicationDocumentsDirectory();
    final name = 'selfie_${DateTime.now().millisecondsSinceEpoch}.jpg';
    final saved = await selfie!.copy(p.join(dir.path, name));
    return saved.path;
  }

  void clearSelfie() {
    selfie = null;
    notifyListeners();
  }


  // String get todayStr => DateFormat('yyyy-MM-dd').format(DateTime.now());

  // DataModel? get today {
  //   for (final r in records) {
  //     if (r.date == todayStr) return r;
  //   }
  //   return null;
  // }

  List<DataModel> records = [];


  Future<void> load() async {
    records = await AttendanceDb.instance.getAll();
    notifyListeners();
  }

  Future<bool> checkIn(double latitude, double longitude) async {
    if (selfie == null || openRecord != null) return false;
    final path = await saveSelfie();
    // final now = DateTime.now();
    final wd = workDate;

    // final stamp = DateTime(
    //   wd.year,
    //   wd.month,
    //   wd.day,
    //   now.hour,
    //   now.minute,
    //   now.second,
    // );
    try {
      await AttendanceDb.instance.insert(
        (DataModel(
          date: DateFormat('yyyy-MM-dd').format(wd),
          checkin: DateTime.now(),
          imagePath: path,
          latitude: latitude,
          longitude: longitude,
        )),
      );
    } catch (e) {
      debugPrint('Checkin faild $e');
      return false;
    }

    selfie = null;
    await load();
    return true;
  }

  Future<void> checkOut() async {
    final r = openRecord;
    if (r == null) return;

    final now = DateTime.now();
    var stamp = DateTime(
      r.checkin.year,
      r.checkin.month,
      r.checkin.day,
      now.hour,
      now.minute,
      now.second,
    );
    // if (stamp.isBefore(r.checkin)) stamp = r.checkin;
    await AttendanceDb.instance.update(
      DataModel(
        id: r.id,
        date: r.date,
        checkin: r.checkin,
        checkout: stamp,
        imagePath: r.imagePath,
        latitude: r.latitude,
        longitude: r.longitude,
      ),
    );
    await load();
  }

  DateTime get workDate {
    if (records.isEmpty) return DateTime.now();
    final last = records.first;
    final d = DateTime.parse(last.date);
    return last.checkout == null ? d : DateTime(d.year, d.month, d.day + 1);
  }

  DataModel? get openRecord =>
      (records.isNotEmpty && records.first.checkout == null)
      ? records.first
      : null;
// -------------------------------------------------------------------------------




}