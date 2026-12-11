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
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MyTicketsProvider>().loadbooking();
    });
  }

   @override
  Widget build(BuildContext context) {

final myTicketsProviderRead = context.read<MyTicketsProvider>();
final myTicketsProviderWatch = context.watch<MyTicketsProvider>();

      if(myTicketsProviderWatch.isloading == true){
        Center(child: CircularProgressIndicator(),);
      }

      if(myTicketsProviderWatch.errorMessage != null){
        Center(child: Text(myTicketsProviderWatch.errorMessage.toString()),);
      }
    return Scaffold(body: TicketlistWidget(enptyText: 'enptyText', showCancel: false, item: 
    myTicketsProviderWatch.upcoming
    ));
  }
}
