import 'package:go_router/go_router.dart';
import 'package:leave_request/data_model.dart';
import 'package:leave_request/form_fill_provider.dart';
import 'package:leave_request/form_list_provider.dart';
import 'package:leave_request/leave_repository.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class FormListScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<FormListScreen> createState() => _FormListScreenState();
}

class _FormListScreenState extends State<FormListScreen> {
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

  Future<void> withdraw(
    List<DataModel> items,
    int idx,
    DataModel oneItem,
  ) async {
    // setState(() {
    //   items.removeAt(idx);
    // });
    try {
      await repo.deleteRequest(oneItem.id!);
      // if (items.isEmpty){
      reload();

      // }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        items.insert(idx, oneItem);
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Could not delete")));
      });
    }
  }

  // String fmt(DateTime d) => d.toString().split(' ')[0];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Student View',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 30,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
        actions: [
          IconButton(onPressed: ()async{
            await context.read<FormListProvider>().logout();
            if (!context.mounted) return;
            context.go('/');
          }, icon: Icon(Icons.logout))
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: ()  =>
           context.push<bool>('/formfill', extra: null),
          // if (result == true) reload();
        

        child: Icon(Icons.add),
      ),

      body: StreamBuilder(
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
                  const Text("Could not load requests"),
                  const SizedBox(height: 12),
                ],
              ),
            );
          }

          final items = snapshot.data ?? [];
          if (items.isEmpty) {
            return const Center(child: Text('No leave request yet'));
          }

          return ListView.separated(
            padding: EdgeInsets.all(16),
            itemCount: items.length,

            separatorBuilder: (context, index) => const SizedBox(height: 20),
            itemBuilder: (context, idx) {
              final oneItem = items[idx];
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: const Color.fromARGB(179, 204, 203, 203),
                ),
                child: Dismissible(
                  key: ValueKey(oneItem.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: .centerRight,
                    padding: EdgeInsets.only(right: 20),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) => withdraw(items, idx, oneItem),

                  child: ListTile(
                    leading: context.watch<FormListProvider>().selectIcon(
                      oneItem.status,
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
                    // onTap: () async {
                    //   final result = await context.push<DataModel>(
                    //     '/formfill',
                    //     extra: leaveRequestDetails[idx],
                    //   );
                    //   if (result != null) {
                    //     leaveRequestDetails[idx] = result;
                    //   }
                    // },

                    subtitle: Text(
                      '${oneItem.date.start.toString().split(' ')[0]}  to  ${oneItem.date.end.toString().split(' ')[0]}',
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(oneItem.halfDay ? 'HALF DAY' : 'FULL DAY'),
                        Text(
                          'Days: ${context.read<FormFillProvider>().countLeaveDays(oneItem.date, oneItem.halfDay)}',
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
