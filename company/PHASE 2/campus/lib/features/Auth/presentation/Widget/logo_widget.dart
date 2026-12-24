// import 'dart:ui';

// import 'package:material_ui/material_ui.dart';

// class LogoWidget extends SliverPersistentHeaderDelegate {
//   final double maxH;
//   final double minH;

//   LogoWidget({this.maxH = 240, this.minH = 90});

//   @override
//   double get maxExtent => maxH;
//   @override
//   double get minExtent => minH;

//   @override
//   Widget build(
//     BuildContext context,
//     double shrinkOffset,
//     bool overlapsContent,
//   ) {
//     final delta = maxH - minH;
//     final t = delta > 0 ? (shrinkOffset / delta).clamp(0.0, 1.0) : 1.0;
//     final logosize = lerpDouble(130, 40, t)!;
//     final fontSize = lerpDouble(32, 18, t)!;

//     return Container(
//       color: Colors.transparent,
//       alignment: Alignment.center,
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Image.asset(
//             'assets/logo/school_logo.png',
//             height: logosize,

//             color: Colors.blue,
//           ),
//           Text(
//             'Campus',
//             style: TextStyle(color: Colors.blue, fontSize: fontSize),
//           ),
//         ],
//       ),
//     );
//   }
//   @override
//  bool shouldRebuild(covariant LogoWidget oldDelegate) =>
//       oldDelegate.maxH != maxH || oldDelegate.minH != minH;  
// }
