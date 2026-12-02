import 'dart:io';
import 'package:attendance_check_in/model/DataBase/attendance_db.dart';
import 'package:attendance_check_in/model/data_model.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';

class SelfieProvider extends ChangeNotifier{
  final picker = ImagePicker();
  File? selfie;

  Future<void> takeSelfie() async{
    final x = await picker.pickImage(source: ImageSource.camera,
    preferredCameraDevice: CameraDevice.front,
    imageQuality: 70,
    maxWidth: 800
    );

    if (x == null) return;
    selfie = File(x.path);
    notifyListeners();
  }


  Future<String> saveSelfie() async{
    final dir = await getApplicationDocumentsDirectory();
    final name = 'selfie_${DateTime.now().millisecondsSinceEpoch}.jpg';
    final saved = await selfie!.copy(p.join(dir.path, name));
    return saved.path;
  }

  void clearSelfie(){
    selfie = null;
    notifyListeners();
  }




  List<DataModel> records = [];

  String get todayStr => DateFormat('yyyy-MM-dd').format(DateTime.now());

  DataModel? get today {
    for (final r in records) {
      if (r.date == todayStr) return r;
    }
    return null;
  }

  Future<void> load() async {
    records = await AttendanceDb.instance.getAll();
    notifyListeners();
  }

  Future<bool> checkIn(double latitude, double longitude) async {
    if (selfie == null || today != null) return false;
    final path = await saveSelfie();
    final now = DateTime.now();
    await AttendanceDb.instance.insert(
      (DataModel(
        date: DateFormat('yyyy-MM-dd').format(now),
        checkin: now,
        imagePath: path,
        latitude: latitude,
        longitude: longitude,
      )),
      
    );
    selfie = null;
      await load();
      return true;
  }




}