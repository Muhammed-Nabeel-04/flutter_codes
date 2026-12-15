import 'package:event_managment/datas/data_model.dart';
import 'package:event_managment/providers/my_tickets_provider.dart';
import 'package:event_managment/widgets/ticketlist_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class HistoryScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  

  @override
  Widget build(BuildContext context) {
    final myTicketsProviderWatch = context.watch<MyTicketsProvider>();

    final List<BookingModel> history = myTicketsProviderWatch.history;

   
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: TicketlistWidget(
          enptyText: 'enptyText',
          item: history,
          errorMessage: myTicketsProviderWatch.errorMessage,
          isloading: myTicketsProviderWatch.isloading,
        ),
      ),
    );
  }
}
