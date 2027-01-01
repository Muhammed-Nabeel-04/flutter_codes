import 'package:campus/features/Home/presentation/controllers/providers/home_screen_provider.dart';
import 'package:campus/features/Home/presentation/screens/add_class_screen.dart';
import 'package:campus/features/Home/presentation/screens/home_screen.dart';
import 'package:campus/features/profile/presentation/screens/profile_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:liquid_glass_bottom_navigator/liquid_glass_bottom_navigator.dart';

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
      if (widget.role == 'teacher') ...[const AddClassScreen()],
      const ProfileScreen(),
    ];

    return Scaffold(
      extendBody: true,
      body: pages[context.watch<HomeScreenProvider>().currentIdx],
      bottomNavigationBar: LiquidGlassNavigationBar(
        currentIndex: context.watch<HomeScreenProvider>().currentIdx,
        onIndexChanged: (value) => setState(
          () => context.read<HomeScreenProvider>().currentIdx = value,
        ),
        items: [
          LiquidGlassNavigationItem(icon: Icons.home_rounded, label: 'Home'),

          if (widget.role == 'teacher') ...[
            LiquidGlassNavigationItem(icon: Icons.school, label: 'Class'),
          ],
          LiquidGlassNavigationItem(
            icon: Icons.person_outline_rounded,
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

//     return Scaffold(
//       extendBody: true,
//       bottomNavigationBar: SafeArea(
//         child: Container(
//           height: 60,
//           margin: const EdgeInsets.only(left: 20, right: 20, bottom: 6),
//           decoration: BoxDecoration(
//             border: Border.all(color: Colors.teal.shade50),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withValues(alpha: 0.1),
//                 spreadRadius: 0,
//                 blurRadius: 24,
//                 offset: const Offset(1, 8),
//               ),
//               // const BoxShadow(
//               //   color: Colors.white,
//               //   spreadRadius: 1,
//               //   blurRadius: 1,
//               //   offset: Offset(-1, -1),
//               // ),
//             ],
//             color: Theme.of(context).colorScheme.surface,
//             borderRadius: BorderRadius.circular(30),
//           ),

//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: [
//               customeIconButton(
//                 context,
//                 0,
//                 Icons.home,
//                 () => context.read<HomeScreenProvider>().bottomNav(0),
//               ), // SizedBox(),
//               customeIconButton(
//                 context,
//                 1,
//                 Icons.school,
//                 () => context.read<HomeScreenProvider>().bottomNav(1),
//               ),
//               customeIconButton(
//                 context,
//                 2,
//                 Icons.person,
//                 () => context.read<HomeScreenProvider>().bottomNav(2),
//               ),
//             ],
//           ),
//         ),
//       ),

//       body: pages[context.watch<HomeScreenProvider>().currentIdx],
//     );
//   }

//   // DashboardGridModel(
//   //   text: 'Class',
//   //   image: 'assets/icons/class.png',
//   //   onTap: const AddClassScreen(),
//   // ),

//   Widget customeIconButton(
//     BuildContext context,
//     int index,
//     IconData icon,
//     void Function()? onPressed,
//     // Color color
//   ) {
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 300),
//       curve: Curves.easeOut,
//       height: 43,
//       width: context.read<HomeScreenProvider>().currentIdx == index ? 100 : 65,
//       decoration: BoxDecoration(
//         color: context.read<HomeScreenProvider>().currentIdx == index
//             ? Theme.of(context).colorScheme.secondary
//             : Colors.grey.shade200,
//         borderRadius: const BorderRadius.all(Radius.circular(30)),
//         boxShadow: const [
//           // if (context.read<HomeScreenProvider>().currentIdx == 1)
//           // BoxShadow(
//           //   color: Colors.black.withValues(alpha: 0.2),
//           //   spreadRadius: 1,
//           //   blurRadius: 2,
//           //   offset: Offset(0, 0),
//           // ),
//         ],
//       ),

//       child: IconButton(
//         onPressed: onPressed,
//         icon: Icon(
//           icon,
//           color: context.read<HomeScreenProvider>().currentIdx == index
//               ? Colors.white
//               : Colors.black,
//         ),
//       ),
//     );
//   }
// }

// import 'package:campus/features/Home/presentation/controllers/providers/home_screen_provider.dart';
// import 'package:campus/features/Home/presentation/screens/add_class_screen.dart';
// import 'package:campus/features/Home/presentation/screens/home_screen.dart';
// import 'package:campus/features/profile/presentation/screens/profile_screen.dart';
// import 'package:material_ui/material_ui.dart';
// import 'package:flutter/services.dart';
// import 'package:provider/provider.dart';

// class NavigationWidget extends StatefulWidget {
//   final String role;
//   const NavigationWidget({super.key, required this.role});

//   @override
//   State<NavigationWidget> createState() => _NavigationWidgetState();
// }

// class _NavigationWidgetState extends State<NavigationWidget> {
//   late final List<Widget> _pages;

//   @override
//   void initState() {
//     super.initState();
//     _pages = [
//       HomeScreen(role: widget.role),
//       const AddClassScreen(),
//       const ProfileScreen(),
//     ];
//   }

//   @override
//   Widget build(BuildContext context) {
//     final currentIdx = context.watch<HomeScreenProvider>().currentIdx;
//     final theme = Theme.of(context);

//     return Scaffold(
//       extendBody:
//           true, // Allows page content to flow smoothly behind the floating bar
//       body: IndexedStack(index: currentIdx, children: _pages),
//       bottomNavigationBar: SafeArea(
//         child: Container(
//           height: 68,
//           margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
//           padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
//           decoration: BoxDecoration(
//             color: theme.colorScheme.surface,
//             borderRadius: BorderRadius.circular(35),
//             border: Border.all(
//               color: theme.colorScheme.outlineVariant.withValues(alpha: 0.3),
//               width: 1,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withValues(alpha: 0.08),
//                 blurRadius: 24,
//                 spreadRadius: 0,
//                 offset: const Offset(0, 8),
//               ),
//             ],
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               _buildNavItem(
//                 context: context,
//                 index: 0,
//                 currentIdx: currentIdx,
//                 outlinedIcon: Icons.home_outlined,
//                 filledIcon: Icons.home_rounded,
//                 label: 'Home',
//               ),
//               _buildNavItem(
//                 context: context,
//                 index: 1,
//                 currentIdx: currentIdx,
//                 outlinedIcon: Icons.school_outlined,
//                 filledIcon: Icons.school_rounded,
//                 label: 'Classes',
//               ),
//               _buildNavItem(
//                 context: context,
//                 index: 2,
//                 currentIdx: currentIdx,
//                 outlinedIcon: Icons.person_outline_rounded,
//                 filledIcon: Icons.person_rounded,
//                 label: 'Profile',
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildNavItem({
//     required BuildContext context,
//     required int index,
//     required int currentIdx,
//     required IconData outlinedIcon,
//     required IconData filledIcon,
//     required String label,
//   }) {
//     final isSelected = currentIdx == index;
//     final theme = Theme.of(context);
//     final activeColor = theme.colorScheme.secondary;

//     return GestureDetector(
//       onTap: () {
//         if (!isSelected) {
//           HapticFeedback.lightImpact();
//           context.read<HomeScreenProvider>().bottomNav(index);
//         }
//       },
//       behavior: HitTestBehavior.opaque,
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeOutCubic,
//         padding: EdgeInsets.symmetric(
//           horizontal: isSelected ? 20 : 16,
//           vertical: 10,
//         ),
//         decoration: BoxDecoration(
//           color: isSelected ? activeColor : Colors.transparent,
//           borderRadius: BorderRadius.circular(28),
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(
//               isSelected ? filledIcon : outlinedIcon,
//               size: 24,
//               color: isSelected
//                   ? theme.colorScheme.onSecondary
//                   : theme.colorScheme.onSurfaceVariant,
//             ),
//             AnimatedSize(
//               duration: const Duration(milliseconds: 250),
//               curve: Curves.easeOutCubic,
//               child: isSelected
//                   ? Padding(
//                       padding: const EdgeInsets.only(left: 8),
//                       child: Text(
//                         label,
//                         style: TextStyle(
//                           color: theme.colorScheme.onSecondary,
//                           fontWeight: FontWeight.w600,
//                           fontSize: 14,
//                         ),
//                       ),
//                     )
//                   : const SizedBox.shrink(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
