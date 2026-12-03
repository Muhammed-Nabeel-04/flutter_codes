import 'dart:io';

import 'package:attendance_check_in/providers/selfie_provider.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class HistoryScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late DateTime month;

  @override
  void initState() {
    super.initState();
    final wd = context.read<SelfieProvider>().workDate;
    month = DateTime(wd.year, wd.month);
  }

  void move(int delta) => setState(() {
    month = DateTime(month.year, month.month + delta);
  });

  @override
  Widget build(BuildContext context) {
    final p = context.watch<SelfieProvider>();
    final list = p.forMonth(month);
    final timeFmt = DateFormat('hh:mm a');

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'CHECK IN',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 30,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 17, 80, 109),
      ),

      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () => move(-1),
                icon: Icon(Icons.chevron_left),
              ),
              Text(
                DateFormat('MMMM yyyy').format(month),
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              IconButton(
                onPressed: () => move(1),
                icon: Icon(Icons.chevron_right),
              ),
            ],
          ),

          Card(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _stat('Present', '${p.presentDays(month)}'),
                  _stat('Late', '${p.lateDays(month)}'),
                  _stat('Hours', p.fmt(p.totalWorked(month))),
                ],
              ),
            ),
          ),

          Expanded(
            child: list.isEmpty
                ? Center(child: Text('No records this month'))
                : ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (_, i) {
                      final r = list[i];
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundImage: FileImage(File(r.imagePath)),
                        ),
                        title: Text(DateFormat('EEE, d MMM').format(DateTime.parse(r.date))),
                        subtitle: Text('In ${timeFmt.format(r.checkin)}   '
                        'Out ${r.checkout == null ? '--' : timeFmt.format(r.checkout!)}'
                        '${p.isLate(r) ? '   (late)' : ''}',
                        ),
                        trailing: Text(r.worked == null ? '' : p.fmt(r.worked!)),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _stat(String label, String value) => Column(
    children: [
      Text(
        value,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
      Text(label),
    ],
  );
}
