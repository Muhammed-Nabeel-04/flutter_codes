import 'package:leave_request_manager/data_model.dart';
import 'package:leave_request_manager/form_list_provider.dart';
import 'package:leave_request_manager/leave_repository.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class ManagerList extends StatefulWidget {
  const new({super.key});

  @override
  State<ManagerList> createState() => _ManagerListState();
}

class _ManagerListState extends State<ManagerList> {
  final repo = LeaveRepository();
  late Stream<List<DataModel>> stream;

  @override
  void initState() {
    super.initState();
    stream = repo.watchReqests();
  }

  void reload() {
    setState(() {
      stream = repo.watchReqests();
    });
  }

  Future<void> changeStatus(DataModel oneItem, String status) async {
    try {
      await repo.updateStatus(oneItem.id!, status);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Could not update Status')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Manager view',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 30,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),

      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: StreamBuilder(
          stream: stream,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Could not load requests'),
                    const SizedBox(height: 12),
                  ],
                ),
              );
            }

            final items = snapshot.data ?? [];
            if (items.isEmpty) {
              return const Center(child: Text('No Leave Requests'));
            }

            items.sort(
              (a, b) => (a.status == 'pending' ? 0 : 1).compareTo(
                b.status == 'pending' ? 0 : 1,
              ),
            );

            return ListView.separated(
              separatorBuilder: (_, _) => const SizedBox(height: 20),
              itemCount: items.length,
              itemBuilder: (context, idx) {
                Padding(padding: EdgeInsets.all(16));
                final oneItem = items[idx];
                return ListTile(
                  leading: context.watch<FormListProvider>().selectIcon(
                    oneItem.status!,
                  ),
                  title: Text(
                    '${oneItem.leaveType} Leave',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: context.watch<FormListProvider>().textColor(
                        oneItem.leaveType,
                      ),
                    ),
                  ),

                  subtitle: Row(
                    children: [
                      Text(
                        '${oneItem.date.start.toString().split(' ')[0]}  to  ${oneItem.date.end.toString().split(' ')[0]}',
                      ),
                      SizedBox(width: 20),
                      if (oneItem.status == 'pending') ...[
                        Row(
                          children: [
                            TextButton(
                              style: TextButton.styleFrom(
                                backgroundColor: const Color.fromARGB(
                                  255,
                                  216,
                                  215,
                                  215,
                                ),
                              ),
                              onPressed: () {
                                changeStatus(oneItem, 'Reject');
                                reload();
                              },
                              child: Icon(Icons.close, color: Colors.red),
                            ),
                            SizedBox(width: 20),
                            TextButton(
                              style: TextButton.styleFrom(
                                backgroundColor: const Color.fromARGB(
                                  255,
                                  216,
                                  215,
                                  215,
                                ),
                              ),

                              onPressed: () {
                                changeStatus(oneItem, 'Approve');
                                reload();
                              },
                              child: Icon(Icons.check, color: Colors.green),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(oneItem.halfDay ? 'HALF DAY' : 'FULL DAY'),
                      Text(
                        'Days: ${context.read<FormListProvider>().countLeaveDays(oneItem.date, oneItem.halfDay)}',
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
