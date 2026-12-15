import 'package:event_managment/datas/data_model.dart';
import 'package:event_managment/providers/booking_screen_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class BookingScreen extends StatefulWidget {
  final EventModel event;
  const new({super.key, required this.event});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  int selectedIndex = -1;
  int quantity = 1;
  bool isLoading = false;

  TicketType? get selected =>
      selectedIndex == -1 ? null : widget.event.ticketTypes[selectedIndex];
  double get toatal => selected == null ? 0 : selected!.price * quantity;

  Future<void> confirmBooking() async {
    final t = selected;
    if (t == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('please select a ticket type')));
      return;
    }
    setState(() => isLoading = true);

    final booking = BookingModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      userId: FirebaseAuth.instance.currentUser?.uid ?? '',
      eventId: widget.event.id,
      eventTitle: widget.event.title,
      eventDate: widget.event.startTime,
      ticketType: t.name,
      quantity: quantity,
      totalPrice: toatal,
      bookedAt: DateTime.now(),
    );

    context.read<BookingScreenProvider>().addBooking(booking);


    if (!mounted) return;
    setState(() => isLoading = false);

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        icon: Icon(Icons.check_circle, color: Colors.green, size: 50),
        title: Text('Booking confirmed'),
        content: Text(
          '${booking.quantity} x ${booking.ticketType} \n'
          'Total: \$ ${booking.totalPrice.toStringAsFixed(0)}',
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: Text('Done'),
          ),
        ],
      ),
    );
  }

  void addOrRemove(int num) {
    setState(() {
      quantity += num;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;


    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey.withValues(alpha: 0.3),
        title: Text(
          'Book Tickets',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 30,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.black.withValues(alpha:  0.1),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(16),
                      child: Image.asset(
                        widget.event.imageUrl,
                        width: 150,
                    height: 150,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              widget.event.title,
                              maxLines: 2,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 22,
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              Icon(Icons.location_on_outlined),
                              SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  '${widget.event.city}, ${widget.event.location}',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),

              Divider(),
              SizedBox(height: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Select Ticket',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                  ),

                  SizedBox(height: 10),
                  SizedBox(
                    child: ListView.separated(
                      shrinkWrap: true,
                      // physics: NeverScrollableScrollPhysics(),
                      separatorBuilder: (context, index) =>
                          SizedBox(height: 20),
                      itemCount: widget.event.ticketTypes.length,
                      itemBuilder: (_, i) {
                        return Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(16),
                            child: Material(
                              color: isDark ? Colors.white : Colors.black.withValues(alpha: 0.1),
                            
                              child: ListTile(
                                onTap: widget.event.ticketTypes[i].available == 0
                                    ? null
                                    : () => setState(() {
                                        selectedIndex = i;
                                        quantity = 1;
                                      }),
                                selected: selectedIndex == i,
                                selectedTileColor: isDark ? Colors.grey:   Color.fromARGB(
                                  255,
                                  146,
                                  201,
                                  227,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                leading: Icon(
                                  Icons.airplane_ticket,
                                  color:
                                      widget.event.ticketTypes[i].name == 'Standard'
                                      ? Colors.blueGrey
                                      : Colors.blue,
                                  size: 40,
                                ),
                                title: Text(
                                  widget.event.ticketTypes[i].name,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                                subtitle: Text(
                                  widget.event.ticketTypes[i].available == 0
                                      ? 'Tickets Not awailable'
                                      : 'Available tickets : ${widget.event.ticketTypes[i].available}',
                                  style: TextStyle(color: Colors.black),
                                ),
                                trailing: Text(
                                  "${widget.event.ticketTypes[i].price} \$",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              Divider(),
              SizedBox(height: 10),

              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Quantity',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                  ),
                  SizedBox(height: 30),

                  Container(
                    width: 150,
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: Colors.black.withValues(alpha:  0.2),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: Colors.white,
                          ),
                          child: IconButton(
                            color: Colors.black,
                            onPressed: () {
                              quantity > 0 ? addOrRemove(-1) : null;
                            },
                            icon: Icon(
                              Icons.remove,
                              size: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Text(quantity.toString(), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),),
                        SizedBox(width: 10),

                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: Colors.white,
                          ),
                          child: IconButton(
                            color: Colors.black,
                            onPressed: () {
                              selected != null && quantity < selected!.available ? 
                               addOrRemove(1) : null;
                            },
                            icon: Icon(
                              Icons.add,
                              size: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Total',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                  ),
                  Text(
                    '${toatal.toStringAsFixed(0)} \$',
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(
                width: 280,
                child: Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                    onPressed: isLoading ? null : confirmBooking,
                    child: Text(
                      'Confirm Booking',
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
