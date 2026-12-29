// import 'package:campus/features/Home/presentation/controllers/providers/add_class_screen_provider.dart';
// import 'package:material_ui/material_ui.dart';
// import 'package:provider/provider.dart';

// class ShowDialogWidget extends StatefulWidget {
//   String name;
//   String section;
//   final String uuid;
//   final List<String> allClasses;
//   bool isloading;
//   final String image;
//   final String title;
//   final String from;
//   new({
//     super.key,
//     required this.isloading,
//     required this.name,
//     required this.section,
//     required this.uuid,
//     required this.allClasses,
//     required this.image,
//     required this.title,
//     required this.from,
//   });

//   @override
//   State<ShowDialogWidget> createState() => _ShowDialogWidgetState();
// }

// class _ShowDialogWidgetState extends State<ShowDialogWidget> {
//   String? message;

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       title: Column(
//         children: [
//           Image.asset('assets/icons/${widget.image}', height: 120, width: 120),
//           const SizedBox(height: 10),
//           Text('Add ${widget.title}', style: const TextStyle(fontSize: 20)),
//         ],
//       ),
//       content: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           TextField(
//             decoration: InputDecoration(
//               labelText: 'Enter ${widget.title} Name',
//             ),
//             onChanged: (value) => widget.name = value.trim(),
//           ),

//           if (widget.from == 'classScreen') ...[
//             TextField(
//               decoration: const InputDecoration(labelText: 'Enter Section'),
//               onChanged: (value) => widget.section = value.trim(),
//             ),
//           ],
//         ],
//       ),
//       actions: [
//         TextButton(
//           onPressed: () {
//             Navigator.pop(context);
//           },
//           child: const Text('Cancel'),
//         ),
//         ElevatedButton(
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Theme.of(context).colorScheme.secondary,
//           ),
//           onPressed: () async {
//             Navigator.pop(context);

//             if (widget.from == 'classScreen') {
//               message = await context
//                   .read<AddClassScreenProvider>()
//                   .addClassCollection(
//                     context,
//                     widget.name,
//                     widget.section,
//                     widget.uuid,
//                     widget.allClasses,
//                   );
//             }

//             if (context.mounted) {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text(message ?? 'Added  succesfully')),
//               );
//             }
//           },
//           child: widget.isloading
//               ? const CircularProgressIndicator()
//               : const Text(
//                   'Save',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//         ),
//       ],
//     );
//   }
// }
