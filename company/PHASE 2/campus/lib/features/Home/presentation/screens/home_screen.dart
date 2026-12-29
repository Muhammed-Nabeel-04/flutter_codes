import 'package:campus/features/Home/presentation/controllers/providers/home_screen_provider.dart';
import 'package:campus/shared/widgets/custom_tiltle_widget.dart';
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
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final providerWatch = context.watch<HomeScreenProvider>();

    // widget.role = 'parent';

    return Scaffold(
      appBar: AppBar(
        // elevation: 5,
        backgroundColor: Theme.of(context).colorScheme.surface,
        // backgroundColor: Colors.white,
        // title: Text('${widget.role} Home'),
        title: Padding(
          padding: const EdgeInsets.only(top: 25),
          child: CustomTiltleWidget(
            title: widget.role == 'student'
                ? 'Student Home'
                : widget.role == 'parent'
                ? 'Parent Home'
                : 'Teacher Home',
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // CustomTiltleWidget(title: '${widget.role} Home',),
              Expanded(
                child: GridView.builder(
                  itemCount: providerWatch.mainList.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: providerWatch.mainList.length % 2 == 0
                        ? 2
                        : 3,
                    crossAxisSpacing: providerWatch.mainList.length % 2 == 0
                        ? 25
                        : 15,
                    mainAxisSpacing: providerWatch.mainList.length % 2 == 0
                        ? 25
                        : 15,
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
                              if (providerWatch.mainList[i].onTap != null) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        providerWatch.mainList[i].onTap!,
                                  ),
                                );
                              }
                            },
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    providerWatch.mainList[i].image,
                                    height:
                                        providerWatch.mainList.length % 2 == 0
                                        ? 60
                                        : 50,
                                    width:
                                        providerWatch.mainList.length % 2 == 0
                                        ? 60
                                        : 50,
                                  ),
                                  const SizedBox(height: 5),
                                  Text(providerWatch.mainList[i].text),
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
            ],
          ),
        ),
      ),
    );
  }
}
