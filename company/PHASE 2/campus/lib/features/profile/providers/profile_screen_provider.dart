import 'dart:developer';
import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

class ProfileFillScreenProvider extends ChangeNotifier{
  bool imagePicked = false;
  File? imagePath;

  Future<void> imagePicker() async{
  final  picker =  ImagePicker();

  final picked = await picker.pickImage(source: ImageSource.gallery);
  if (picked != null){
      imagePath = File(picked.path);
      imagePicked = true;
      log(imagePath.toString());
      notifyListeners();
  }
  }


}