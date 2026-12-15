import 'package:attendance_check_in/screens/day_history_screen.dart';
import 'package:attendance_check_in/screens/month_history_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class TabbarNav extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'History',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 30,
              color: Colors.white,
            ),
          ),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 17, 80, 109),
          bottom: TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.white,
            tabs: [
              Tab(icon: Icon(Icons.sunny),),
              Tab(icon: Icon(Icons.list_alt_outlined),)
              
            ]),
            
        ),
        body: TabBarView(children: [ DayHistoryScreen(),
          HistoryScreen()
        ]) ,
        )
        
        );
  }
}