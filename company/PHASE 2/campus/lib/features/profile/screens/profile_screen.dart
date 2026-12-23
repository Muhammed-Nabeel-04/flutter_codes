import 'package:campus/features/Auth/Providers/authentication_provider.dart';
import 'package:campus/features/Home/providers/home_screen_provider.dart';
import 'package:campus/features/profile/providers/profile_screen_provider.dart';
import 'package:campus/shared/widgets/custom_tiltle_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(top: 25),
          child: const CustomTiltleWidget(title: 'Profile Screen'),
        ),
        centerTitle: false,
        // backgroundColor: Color(0xFFD1D8D4),
        actions: [
          IconButton(
            onPressed: () {
              context.read<ProfileFillScreenProvider>().showLogoutDialog(context);
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // CustomTiltleWidget(title: 'My Profile',)
              // Text('My Profile' , style: TextStyle(fontSize: 30, color: Colors.teal.shade300),)
            ],
          ),
        ),
      ),
    );
  }
}
