import 'package:campus/features/Home/presentation/controllers/providers/add_class_screen_provider.dart';
import 'package:campus/features/Home/presentation/controllers/providers/home_screen_provider.dart';
import 'package:campus/features/profile/presentation/screens/profile_screen.dart';
import 'package:campus/shared/widgets/custom_circleavathar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  String role;
  new({super.key, required this.role});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // context.read<AuthenticationProvider>().clearControler();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeScreenProvider>().getUserData(context);
      context.read<HomeScreenProvider>().selectRole(widget.role);
      final uuid = FirebaseAuth.instance.currentUser!.uid;
      context.read<AddClassScreenProvider>().getStreamClass(uuid);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final homeProviderWatch = context.watch<HomeScreenProvider>();

    // widget.role = 'parent';

    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.teal.shade400,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(50),
                    bottomRight: Radius.circular(50),
                  ),
                ),
                width: double.infinity,
                height: 200,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 20, top: 60),
                      child: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (context
                                      .watch<HomeScreenProvider>()
                                      .userData !=
                                  null) ...[
                                Text(
                                  context
                                      .watch<HomeScreenProvider>()
                                      .greetings(),
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  context
                                      .watch<HomeScreenProvider>()
                                      .userData!
                                      .name
                                      .toString(),
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    fontSize: 26,
                                  ),
                                ),
                              ] else ...[
                                Container(
                                  width: 100,
                                  height: 15,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.3),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Container(
                                  width: 180,
                                  height: 28,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.3),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          Spacer(),

                          Padding(
                            padding: const EdgeInsets.only(right: 20),
                            child: GestureDetector(
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const ProfileScreen(),
                                ),
                              ),
                              child: Container(
                                width: 70,
                                height: 70,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(50),
                                  ),
                                ),
                                child: const Stack(
                                  children: [
                                    Center(
                                      child: CustomCircleavathar(
                                        onClick: false,
                                        calling: 'home',
                                        small: true,
                                      ),
                                    ),
                                    Positioned(child: InkWell()),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Text(
                    //   widget.role == 'student'
                    //       ? 'Student Home'
                    //       : widget.role == 'parent'
                    //       ? 'Parent Home'
                    //       : 'Teacher Home',
                    //   style: const TextStyle(
                    //     fontWeight: FontWeight.bold,
                    //     fontSize: 25,
                    //     color: Colors.white,
                    //   ),
                    // ),
                  ],
                ),
              ),

              const SizedBox(height: 150),
              Padding(
                padding: const EdgeInsets.only(left: 24, right: 28),
                child: Row(
                  children: [
                    Text(
                      'Quick Actions',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    Text('Tap to open'),
                  ],
                ),
              ),
              SizedBox(height: 5),

              Expanded(
                child: Container(
                  padding: EdgeInsets.only(left: 20, right: 20),
                  child: GridView.builder(
                    padding: EdgeInsets.all(5),
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: homeProviderWatch.mainList.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: homeProviderWatch.mainList.length % 2 == 0
                          ? 2
                          : 3,
                      crossAxisSpacing:
                          homeProviderWatch.mainList.length % 2 == 0 ? 25 : 15,
                      mainAxisSpacing:
                          homeProviderWatch.mainList.length % 2 == 0 ? 25 : 15,
                    ),
                    itemBuilder: (context, i) {
                      return Container(
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade500,
                              spreadRadius: 1,
                              blurRadius: 8,
                              offset: const Offset(6, 6),
                            ),
                            const BoxShadow(
                              color: Colors.white,
                              spreadRadius: 1,
                              blurRadius: 8,
                              offset: Offset(-6, -6),
                            ),
                          ],
                        ),
                        // elevation: 4,
                        child: ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(8),
                          child: Material(
                            child: InkWell(
                              onTap: () {
                                if (homeProviderWatch.mainList[i].onTap !=
                                    null) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          homeProviderWatch.mainList[i].onTap!,
                                    ),
                                  );
                                }
                              },
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      homeProviderWatch.mainList[i].image,
                                      height:
                                          homeProviderWatch.mainList.length %
                                                  2 ==
                                              0
                                          ? 60
                                          : 40,
                                      width:
                                          homeProviderWatch.mainList.length %
                                                  2 ==
                                              0
                                          ? 60
                                          : 40,
                                    ),
                                    const SizedBox(height: 5),
                                    Text(homeProviderWatch.mainList[i].text),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            top: 145,
            right: 30,
            left: 30,
            bottom: 500,
            child: Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade400,
                    spreadRadius: 1,
                    blurRadius: 4,
                    offset: Offset(0, 6),
                  ),
                ],
                color: Color(0xFFEEEEEE),
                borderRadius: BorderRadius.circular(16),
              ),
              height: 300,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (context.watch<HomeScreenProvider>().userData != null &&
                        context.watch<HomeScreenProvider>().userData!.role ==
                            'teacher') ...[
                      //.................
                      Text('Class overview', style: TextStyle(fontSize: 13)),
                      Text(
                        '${homeProviderWatch.userData!.subject} Dept.',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 20),
                      Container(
                        padding: EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: const Color(0x63B2DFDB),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Column(
                              children: [
                                Text(
                                  context
                                      .watch<AddClassScreenProvider>()
                                      .allDocs
                                      .length
                                      .toString(),
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 25,
                                  ),
                                ),
                                Text('Classes'),
                              ],
                            ),
                            SizedBox(
                              height: 50,
                              child: VerticalDivider(
                                color: Colors.black26,
                                width: 0,
                              ),
                            ),
                            Column(
                              children: [
                                Text(
                                  context
                                      .watch<AddClassScreenProvider>()
                                      .calculateSections()
                                      .toString(),
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 25,
                                  ),
                                ),
                                Text('Sections'),
                              ],
                            ),
                            SizedBox(
                              height: 50,
                              child: VerticalDivider(
                                color: Colors.black26,
                                width: 0,
                              ),
                            ),
                            Column(
                              children: [
                                Text(
                                  '0',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 25,
                                  ),
                                ),
                                Text('Students'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ] else ...[
                      Container(
                        height: 13,
                        width: 80,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: Colors.black.withValues(alpha: 0.2),
                        ),
                      ),
                      SizedBox(height: 15),
                      Container(
                        height: 13,
                        width: 110,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: Colors.black.withValues(alpha: 0.2),
                        ),
                      ),
                      SizedBox(height: 20),
                      Container(
                        height: 65,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: Colors.black.withValues(alpha: 0.2),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
