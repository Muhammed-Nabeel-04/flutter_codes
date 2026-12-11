import 'package:event_managment/datas/data_model.dart';
import 'package:material_ui/material_ui.dart';

class TicketlistWidget extends StatelessWidget {
  final List<BookingModel> item;
  final bool showCancel;
  final String enptyText;

  const new({
    super.key,
    required this.enptyText,
    required this.showCancel,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {

    

    return Scaffold(
      body: Padding(padding: EdgeInsetsGeometry.all(16),
      child: Column(
        children: [
          SizedBox(
            height: 300,
            child: ListView.builder(
              itemCount: item.length,
              itemBuilder: (context, i) => Container(
                child: Row(
                  children: [
                    Icon(Icons.airplane_ticket_rounded),
                    Column(
                      children: [
                        Text(item[i].eventTitle)
                      ],
                    )
                  ],
                ),
              )),
          )
        ],
      ),
      ),
    );
  }
}
