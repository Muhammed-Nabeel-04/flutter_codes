import 'package:event_managment/datas/data_model.dart';
import 'package:event_managment/providers/my_tickets_provider.dart';
import 'package:event_managment/widgets/ticketlist_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class UpcomingScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<UpcomingScreen> createState() => _UpcomingScreenState();
}

class _UpcomingScreenState extends State<UpcomingScreen> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MyTicketsProvider>().loadbooking();
    });
  }
  
  @override
  Widget build(BuildContext context) {
    final myTicketsProviderWatch = context.watch<MyTicketsProvider>();
    final List<BookingModel> upcoming = myTicketsProviderWatch.upcoming;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: TicketlistWidget(
          enptyText: 'enptyText',
          item: upcoming,
          errorMessage: myTicketsProviderWatch.errorMessage,
          isloading: myTicketsProviderWatch.isloading,
          showCancel: false,
        ),
      ),
    );
  }
}
