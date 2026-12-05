import 'dart:io';

import 'package:attendance_check_in/providers/history_screen_provider.dart';
import 'package:attendance_check_in/providers/selfie_provider.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class DayHistoryScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<DayHistoryScreen> createState() => _DayHistoryScreenState();
}

class _DayHistoryScreenState extends State<DayHistoryScreen> {
  late DateTime month;

  @override
  void initState() {
    super.initState();
    final selfieProviderRead = context.read<SelfieProvider>();
    final wd = selfieProviderRead.workDate;

    month = DateTime(wd.year, wd.month, wd.day);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<HistoryScreenProvider>().getData(
          selfieProviderRead.records,
        );
      }
    });
  }

  void moveMonth(int addOrRemove) => setState(() {
    month = DateTime(month.year, month.month , month.day + addOrRemove);
  });


  @override
  Widget build(BuildContext context) {
    final historyScreenProviderWatch = context.watch<HistoryScreenProvider>();
            // final historyScreenProviderRead = context.read<HistoryScreenProvider>();

    

    final timeFmt = DateFormat('hh:mm a');
    final list = historyScreenProviderWatch.forDay(month);

    return Scaffold(

      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () => moveMonth(-1),
                icon: Icon(Icons.chevron_left),
              ),
              Text(
                DateFormat('d MMMM').format(month),
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              IconButton(
                onPressed: () => moveMonth(1),
                icon: Icon(Icons.chevron_right),
              ),
            ],
          ),

        
          Expanded(
            child: list.isEmpty
                ? Center(child: Text('No records this Day'))
                : ListView.builder(
                    itemCount: list.length,
                    itemBuilder: (_, i) {
                      final r = list[i];
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundImage: FileImage(File(r.imagePath)),
                        ),
                        title: Text(
                          DateFormat('EEE, d MMM')
                              .format(DateTime.parse(r.date)),
                        ),
                        subtitle: Text(
                          'In ${timeFmt.format(r.checkin)}   '
                          'Out ${r.checkout == null ? '--' : timeFmt.format(r.checkout!)}'
                          '${historyScreenProviderWatch.isLate(r) ? '   (late)' : ''}',
                        ),
                        trailing: Text(
                          r.worked == null
                              ? ''
                              : historyScreenProviderWatch.fmt(r.worked!),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
