import 'dart:io';
import 'package:material_ui/material_ui.dart';

class ImageWidget extends StatelessWidget {
  final String photoPath;
  final String name;
  const new({super.key,
  required this.photoPath,
  required this.name
  });

  @override
  Widget build(BuildContext context) {
     Widget userAvatar(String? photoPath, String name){
      final file = photoPath != null ? File(photoPath) : null;
      final exists = file != null && file.existsSync();
      return CircleAvatar(
        backgroundImage:  exists ? FileImage(file) : null,
        child: exists ? null : Text(name.isNotEmpty ? name[0].toUpperCase() : '?'),
      );
    }


    return userAvatar(photoPath, name);
  }
}