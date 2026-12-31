import 'package:campus/features/Home/presentation/controllers/providers/home_screen_provider.dart';
import 'package:campus/features/Home/presentation/screens/add_class_screen.dart';
import 'package:campus/features/Home/presentation/screens/home_screen.dart';
import 'package:campus/features/profile/presentation/screens/profile_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class NavigationWidget extends StatefulWidget {
  final String role;
  const new({super.key, required this.role});

  @override
  State<NavigationWidget> createState() => _NavigationWidgetState();
}

class _NavigationWidgetState extends State<NavigationWidget> {
  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [
      HomeScreen(role: widget.role),
      const AddClassScreen(),
      const ProfileScreen(),
    ];
    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: Container(
          height: 60,
          margin: const EdgeInsets.only(left: 20, right: 20, bottom: 6),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.teal.shade50),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade400,
                spreadRadius: 1,
                blurRadius: 1,
                offset: const Offset(1, 1),
              ),
              const BoxShadow(
                color: Colors.white,
                spreadRadius: 1,
                blurRadius: 1,
                offset: Offset(-1, -1),
              ),
            ],
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              customeIconButton(
                context,
                0,
                Icons.home,
                () => context.read<HomeScreenProvider>().bottomNav(0),
              ), // SizedBox(),
              customeIconButton(
                context,
                1,
                Icons.school,
                () => context.read<HomeScreenProvider>().bottomNav(1),
              ),
              customeIconButton(
                context,
                2,
                Icons.person,
                () => context.read<HomeScreenProvider>().bottomNav(2),
              ),
            ],
          ),
        ),
      ),

      body: pages[context.watch<HomeScreenProvider>().currentIdx],
    );
  }

  // DashboardGridModel(
  //   text: 'Class',
  //   image: 'assets/icons/class.png',
  //   onTap: const AddClassScreen(),
  // ),

  Widget customeIconButton(
    BuildContext context,
    int index,
    IconData icon,
    void Function()? onPressed,
    // Color color
  ) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
      height: 43,
      width: context.read<HomeScreenProvider>().currentIdx == index ? 100 : 65,
      decoration: BoxDecoration(
        color: context.read<HomeScreenProvider>().currentIdx == index
            ? Theme.of(context).colorScheme.secondary
            : Colors.grey.shade200,
        borderRadius: const BorderRadius.all(Radius.circular(30)),
        boxShadow: const [
          // if (context.read<HomeScreenProvider>().currentIdx == 1)
          // BoxShadow(
          //   color: Colors.black.withValues(alpha: 0.2),
          //   spreadRadius: 1,
          //   blurRadius: 2,
          //   offset: Offset(0, 0),
          // ),
        ],
      ),

      child: IconButton(
        onPressed: onPressed,
        icon: Icon(
          icon,
          color: context.read<HomeScreenProvider>().currentIdx == index
              ? Colors.white
              : Colors.black,
        ),
      ),
    );
  }
}
