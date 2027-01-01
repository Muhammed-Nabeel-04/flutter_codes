import 'package:campus/Core/Theme/theme_provider.dart';
import 'package:campus/features/Auth/presentation/Screens/forget_pass_screen.dart';
import 'package:campus/features/Home/presentation/controllers/providers/home_screen_provider.dart';
import 'package:campus/features/profile/data/datasources/profile_local_data.dart';
import 'package:campus/features/profile/presentation/controllers/providers/profile_screen_provider.dart';
import 'package:campus/features/profile/presentation/screens/profile_fill_screen.dart';
import 'package:campus/features/profile/presentation/widgets/custom_switch_widget.dart';
import 'package:campus/shared/controllers/main_provider.dart';
import 'package:campus/shared/widgets/custom_app_bar_widget.dart';
import 'package:campus/shared/widgets/custom_circleavathar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // @override
  // void initState() {
  //   super.initState();
  //   final userData = context.read<HomeScreenProvider>().userData;
  //     context.read<ProfileFillScreenProvider>().userCurrentData == userData;
  // }

  @override
  Widget build(BuildContext context) {
    final homeProviderWatch = context.watch<HomeScreenProvider>();

    return Scaffold(
      appBar: CustomAppBarWidget(title: 'My Profile', actions: [

        ],
      ),

      body: homeProviderWatch.isloading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsetsGeometry.only(
                  left: 20,
                  right: 20,
                  bottom: 20,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Material(
                      elevation: 1,
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          // color: Colors.white12,
                          borderRadius: BorderRadius.circular(20),
                        ),

                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 10,
                            right: 10,
                            top: 20,
                            bottom: 20,
                          ),
                          child: Row(
                            children: [
                              const CustomCircleavathar(
                                onClick: false,
                                calling: 'home',
                              ),

                              const SizedBox(width: 20),

                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      homeProviderWatch.userData!.name,
                                      softWrap: true,

                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      homeProviderWatch.userData!.email,
                                      style: TextStyle(
                                        color: Colors.grey.shade600,
                                      ),
                                      // softWrap: true,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 15),
                                    SizedBox(
                                      width: 120,
                                      height: 40,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Theme.of(context)
                                              .colorScheme
                                              .secondary,
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadiusGeometry.circular(
                                                  30,
                                                ),
                                          ),
                                        ),
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) =>
                                                  const ProfileFillScreen(
                                                    fromWhichScreen: 'home',
                                                  ),
                                            ),
                                          );
                                        },
                                        child: const Text(
                                          'Edit Profile',
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    const Row(children: [SizedBox(width: 9), Text('Details')]),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        // color: Colors.teal.shade50
                        color: Colors.white,
                      ),
                      child: Column(
                        children: [
                          if (homeProviderWatch.userData!.role ==
                              'teacher') ...[
                            detailsRow(
                              Icons.school,
                              'Class',
                              homeProviderWatch.userData!.claas.toString(),
                            ),
                            Divider(color: Colors.grey.shade300),
                            detailsRow(
                              Icons.subject,
                              'Subject',
                              homeProviderWatch.userData!.subject.toString(),
                            ),
                          ],

                          if (homeProviderWatch.userData!.role == 'parent') ...[
                            detailsRow(
                              Icons.perm_identity_sharp,
                              'Student Id',
                              homeProviderWatch.userData!.studentId.toString(),
                            ),
                          ],

                          if (homeProviderWatch.userData!.role ==
                              'student') ...[
                            detailsRow(
                              Icons.school,
                              'Class',
                              homeProviderWatch.userData!.claas.toString(),
                            ),
                            Divider(color: Colors.grey.shade300),
                            detailsRow(
                              Icons.numbers,
                              'Roll Number',
                              homeProviderWatch.userData!.rollNum.toString(),
                            ),
                            Divider(color: Colors.grey.shade300),
                            detailsRow(
                              Icons.phone,
                              'phone',
                              homeProviderWatch.userData!.phone.toString(),
                            ),
                          ],
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),
                    const Divider(),

                    ListView.separated(
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 15),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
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
                            Material(
                              elevation: 1,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadiusGeometry.circular(16),
                              ),
                              child: ListTile(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    16,
                                  ),
                                ),
                                tileColor: Colors.white,

                                title: Text(
                                  ProfileLocalData().tiles[i].title,
                                  style: i == 5
                                      ? const TextStyle(color: Colors.red)
                                      : null,
                                ),
                                leading: Icon(
                                  ProfileLocalData().tiles[i].icon,
                                  color: i == 5 ? Colors.red : null,
                                ),
                                trailing: i == 0
                                    ? CustomSwitchWidget(
                                        value: context
                                            .watch<ThemeProvider>()
                                            .swith,
                                        onChanged: (value) {
                                          context
                                              .read<ThemeProvider>()
                                              .toggle();
                                          context.read<ThemeProvider>().swith =
                                              value;
                                        },
                                      )
                                    : i == 1
                                    ? CustomSwitchWidget(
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
                                  if (i == 2) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => const ForgetPassScreen(
                                          title: 'Change',
                                        ),
                                      ),
                                    );
                                  }
                                },
                              ),
                            ),

                            // ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget detailsRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon),
        const SizedBox(width: 25),
        Text(label, style: const TextStyle(fontSize: 17)),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ],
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
          // const SizedBox(height: 2),
        ],
        Row(children: [const SizedBox(width: 9), Text(title)]),
        const SizedBox(height: 10),
      ],
    ],
  );
}
