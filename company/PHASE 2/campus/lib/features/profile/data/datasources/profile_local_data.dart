import 'package:campus/features/profile/data/model/list_tile_model.dart';
import 'package:material_ui/material_ui.dart';

class ProfileLocalData {
  List<ListTileModel> tiles = [
    ListTileModel(icon: Icons.dark_mode, title: 'Dark Mode'),
    ListTileModel(icon: Icons.notifications, title: 'Notifications'),
    ListTileModel(icon: Icons.password_outlined, title: 'Change Password'),
    ListTileModel(icon: Icons.help_outline, title: 'Help'),
    ListTileModel(icon: Icons.info_outline, title: 'About'),
    ListTileModel(icon: Icons.logout, title: 'LogOut'),
  ];
}
