

import 'package:event_managment/screens/history_screen.dart';
import 'package:event_managment/screens/upcoming_screen.dart';
import 'package:material_ui/material_ui.dart';

class MyTicketsScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<MyTicketsScreen> createState() => _MyTicketsScreenState();
}

class _MyTicketsScreenState extends State<MyTicketsScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
      
        backgroundColor: Colors.grey.withValues(alpha: 0.3),
          title: Text(
            'Book Tickets',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black,
              fontSize: 30,
            ),
          ),
          centerTitle: true,
      
          bottom: TabBar(
            labelColor: Colors.black ,            
            unselectedLabelColor: Colors.black,
            indicatorColor: Colors.black,
                        
            tabs: [
            Tab(child: Icon(Icons.history), ),
            Tab(child: Icon(Icons.upcoming_outlined))
          ]),
        
        ),
      
        body: TabBarView(children: [ HistoryScreen(),
          UpcomingScreen()
        ]),
      ),
    );
  }
}