
import 'package:event_managment/screens/events_screen.dart';
import 'package:event_managment/navigation/my_tickets_nav.dart';
import 'package:material_ui/material_ui.dart';

class BottomNav extends StatefulWidget {
  const new({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {

    int currentIndex = 0;
    List<Widget> pages = [EventsScreen(), MyTicketsScreen()];

  @override
  Widget build(BuildContext context) {
     final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        selectedFontSize: 17,
        selectedItemColor: isDark ? Colors.white : Colors.black,
        // Theme.of(context).colorScheme.onPrimary,
        currentIndex: currentIndex,
        onTap: (value) => setState(() {
          currentIndex = value;
        }),
        items: [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home',),
        BottomNavigationBarItem(icon: Icon(Icons.airplane_ticket), label: 'My Tickets')
      ]),
      body: pages[currentIndex],
    );
  }
}