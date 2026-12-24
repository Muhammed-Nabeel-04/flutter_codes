import 'dart:io';

import 'package:campus/Core/Theme/theme_provider.dart';
import 'package:campus/features/Home/presentation/controllers/providers/home_screen_provider.dart';
import 'package:campus/features/profile/data/datasources/profile_local_data.dart';
import 'package:campus/features/profile/presentation/controllers/providers/profile_screen_provider.dart';
import 'package:campus/features/profile/presentation/screens/profile_fill_screen.dart';
import 'package:campus/shared/controllers/main_provider.dart';
import 'package:campus/shared/widgets/custom_circleavathar.dart';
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
    final homeProviderWatch = context.watch<HomeScreenProvider>();

    return Scaffold(
      appBar: AppBar(
        // title: Padding(
        //   padding: const EdgeInsets.only(top: 25),
        //   child: const CustomTiltleWidget(title: 'Profile Screen'),
        // ),
        title: Text(
          'My Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        // backgroundColor: Color(0xFFD1D8D4),
        actions: [
          IconButton(
            onPressed: () {
              context.read<ProfileFillScreenProvider>().showLogoutDialog(
                context,
              );
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),

      body: homeProviderWatch.isloading
          ? Center(child: CircularProgressIndicator())
          : SafeArea(
              child: Padding(
                padding: EdgeInsetsGeometry.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        CustomCircleavathar(onClick: false, calling: 'home'),
                        // Stack(
                        //   children: [
                        //     CircleAvatar(
                        //       radius: 55,
                        //       backgroundColor: Colors.grey.shade300,
                        //       backgroundImage:
                        //           homeProviderWatch.userData!.image != null
                        //           ? FileImage(
                        //               File(homeProviderWatch.userData!.image!),
                        //             )
                        //           : null,
                        //       child: homeProviderWatch.userData!.image == null
                        //           ? Icon(
                        //               Icons.person_outlined,
                        //               size: 55,
                        //               color: Theme.of(context).colorScheme.secondary,
                        //             )
                        //           : null,
                        //     ),
                        //     Positioned(
                        //       bottom: 5,
                        //       right: 5,
                        //       child: CircleAvatar(
                        //         radius: 15,
                        //         backgroundColor: Colors.white70,
                        //         child: Icon(
                        //           Icons.edit,
                        //           size: 19,
                        //           color: Theme.of(context).colorScheme.secondary,
                        //         ),
                        //       ),
                        //     ),
                        //   ],
                        // ),
                        SizedBox(width: 20),

                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              homeProviderWatch.userData!.name,

                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              homeProviderWatch.userData!.email,
                              style: TextStyle(color: Colors.grey.shade600),
                            ),
                            SizedBox(height: 15),
                            SizedBox(
                              width: 120,
                              height: 40,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Theme.of(context)
                                      .colorScheme
                                      .secondary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      30,
                                    ),
                                  ),
                                ),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => ProfileFillScreen(),
                                    ),
                                  );
                                },
                                child: Text('Edit Profile'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 20),

                    SizedBox(
                      height: 560,
                      child: Column(
                        children: [
                          // ListTile(
                          //   title: context.watch<HomeScreenProvider>().,
                          // ),
                          Expanded(
                            child: ListView.separated(
                              separatorBuilder: (context, index) =>
                                  SizedBox(height: 15),
                              // shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: ProfileLocalData().tiles.length,
                              itemBuilder: (context, i) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    dividers(i, 0, 'Settings'),
                                    dividers(i, 2, 'Security'),
                                    dividers(i, 3, 'Others'),

                                    // Container(
                                    //   decoration: i == 5
                                    //       ? BoxDecoration(
                                    //         borderRadius: BorderRadius.circular(30),
                                    //           gradient: LinearGradient(
                                    //             colors: [
                                    //               Color.fromARGB(255, 217, 113, 111), // Lighter/brighter red
                                    //               Color.fromARGB(255, 211, 177, 177), // Your original darker red
                                    //             ],
                                    //             begin: Alignment.centerLeft,
                                    //             end: Alignment.centerRight,
                                    //           ),
                                    //         )
                                    //       : null,
                                    // child:
                                    ListTile(
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadiusGeometry.circular(30),
                                      ),
                                      tileColor: Colors.white,

                                      title: Text(
                                        ProfileLocalData().tiles[i].title,
                                        style: i == 5
                                            ? TextStyle(color: Colors.red)
                                            : null,
                                      ),
                                      leading: Icon(
                                        ProfileLocalData().tiles[i].icon,
                                        color: i == 5 ? Colors.red : null,
                                      ),
                                      trailing: i == 0
                                          ? Switch(
                                              inactiveThumbColor: Theme.of(
                                                context,
                                              ).colorScheme.secondary,
                                              activeThumbColor: Colors.white,
                                              activeTrackColor: Theme.of(
                                                context,
                                              ).colorScheme.secondary,
                                              value: context
                                                  .watch<ThemeProvider>()
                                                  .swith,
                                              onChanged: (value) {
                                                context
                                                    .read<ThemeProvider>()
                                                    .toggle();
                                                context
                                                        .read<ThemeProvider>()
                                                        .swith =
                                                    value;
                                              },
                                            )
                                          : i == 1
                                          ? Switch(
                                              inactiveThumbColor: Theme.of(
                                                context,
                                              ).colorScheme.secondary,
                                              activeThumbColor: Colors.white,
                                              activeTrackColor: Theme.of(
                                                context,
                                              ).colorScheme.secondary,
                                              value: context
                                                  .watch<MainProvider>()
                                                  .notification,
                                              onChanged: (value) {
                                                context
                                                    .read<MainProvider>()
                                                    .notificationToggle(value);
                                              },
                                            )
                                          : null,
                                      onTap: () {
                                        if (i == 5) {
                                          context
                                              .read<ProfileFillScreenProvider>()
                                              .showLogoutDialog(context);
                                        }
                                      },
                                    ),
                                    // ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

Widget dividers(int i, int j, String title) {
  return Column(
    children: [
      if (i == j) ...[
        if (i > 0) ...[
          // SizedBox(height: 3),
          Divider(color: Colors.grey.shade300),
          SizedBox(height: 5),
        ],
        Row(children: [SizedBox(width: 9), Text(title)]),
        SizedBox(height: 10),
      ],
    ],
  );
}
