import 'package:flutter/widgets.dart';

class HomeScreen extends StatefulWidget {
  final String role;
  const new({super.key,
  required this.role
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}