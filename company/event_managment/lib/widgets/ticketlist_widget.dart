import 'package:event_managment/datas/data_model.dart';
import 'package:event_managment/providers/my_tickets_provider.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';

class TicketlistWidget extends StatefulWidget {
  final List<BookingModel> item;
  final bool showCancel;
  final String enptyText;
  final bool isloading;
  final String? errorMessage;

  const new({
    super.key,
    required this.enptyText,
    this.showCancel = true,
    required this.item,
    required this.isloading,
    required this.errorMessage,
  });

  @override
  State<TicketlistWidget> createState() => _TicketlistWidgetState();
}

class _TicketlistWidgetState extends State<TicketlistWidget> {
  Widget rowWidget(String text, dynamic value) {
    return Row(children: [Text(text), Spacer(), Text(value)]);
  }

  Future<void> qrAndcancel(BookingModel m) async {
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(
          '${m.eventTitle} ',
          textAlign: TextAlign.center,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),

        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.white,
                ),

                child: QrImageView(
                  data: m.id,
                  version: QrVersions.auto,
                  size: 80,
                ),
              ),

              const SizedBox(height: 16),

              rowWidget('Date', DateFormat('E d/MM/yyyy').format(m.eventDate)),
              rowWidget('Time', DateFormat('h:mm a').format(m.eventDate)),
              rowWidget('Ticket', m.ticketType),
              rowWidget('Quantity', m.quantity.toString()),
              rowWidget('Total', m.totalPrice.toString()),
              rowWidget('Status', m.status.toString()),
              rowWidget('Booking ID', m.id),
              SizedBox(height: 16),
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: const Color.fromARGB(255, 238, 188, 185),
                ),
                child: Row(
                  children: [
                    Text(
                      'Cancelation Request',
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    IconButton(
                      onPressed: () {
                        context.read<MyTicketsProvider>().requestCancelation(m);
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.highlight_remove_rounded,
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isloading) {
      return Center(child: CircularProgressIndicator());
    } else if (widget.item.isEmpty) {
      return Scaffold(body: Center(child: Text('No Tickets')));
    } else if (widget.errorMessage != null) {
      return Center(child: Text(widget.errorMessage.toString()));
    }

    return Column(
      children: [
        SizedBox(
          height: 300,
          child: ListView.separated(
            separatorBuilder: (context, index) => SizedBox(height: 15),
            itemCount: widget.item.length,
            itemBuilder: (context, i) => Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.pink.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Icon(Icons.airplane_ticket_rounded, size: 50),

                  SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.item[i].eventTitle,
                        style: TextStyle(
                          overflow: TextOverflow.ellipsis,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      Text(
                        DateFormat('E d MMMM yyyy h:mm a')
                            .format(widget.item[i].eventDate),
                      ),
                      Text(
                        '${widget.item[i].quantity} x ${widget.item[i].ticketType}',
                      ),
                    ],
                  ),
                  Spacer(),
                  IconButton(
                    onPressed: () {},
                    icon: widget.showCancel
                        ? Text(
                            'Canceled',
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        : IconButton(
                            onPressed: () => qrAndcancel(widget.item[i]),
                            icon: Icon(Icons.arrow_forward_ios),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
