import 'package:event_managment/screens/booking_screen.dart';
import 'package:event_managment/datas/data_model.dart';
import 'package:event_managment/widgets/widget_container.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class EventDetailsScreen extends StatelessWidget {
  final EventModel event;
  const new({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    final datefmt = DateFormat('EEE, d MMM yyyy');
    final timefmt = DateFormat('h:mm a');

    final isDark = Theme.of(context).brightness == Brightness.dark;

    void navigatToBooking(){
      Navigator.push(context, MaterialPageRoute(builder: (_)=> BookingScreen(event: event)));
    }

    return Scaffold(
      // appBar: AppBar(backgroundColor: Colors.transparent),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 600,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.asset(event.imageUrl, fit: BoxFit.cover),
                  ),
                  Positioned(
                    top: 20,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.3),
                      ),
                      child: Text(
                        textAlign: TextAlign.center,
                        event.title,
                        style: TextStyle(
                          fontSize: 40,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 10,
                    right: 10,
                    bottom: 10,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        // color: Colors.amber,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Container(
                          padding: EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            event.organizer,
                            // textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontSize: 30,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              color:  Colors.blueGrey.withOpacity(0.1),
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  WidgetContainer(
                    icons: Icons.calendar_month,
                    text: datefmt.format(event.startTime),
                  ),
                  SizedBox(height: 10),
                  WidgetContainer(
                    icons: Icons.timelapse,
                    text:
                        '${timefmt.format(event.startTime)} - ${timefmt.format(event.endTime)}',
                  ),

                  SizedBox(height: 10),
                  WidgetContainer(
                    icons: Icons.location_on_outlined,
                    text: '${event.city}, ${event.location}',
                  ),
                  SizedBox(height: 15),

                  Divider(),

                  // SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'About',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 30,
                          ),
                        ),
                        Text(event.description, style: TextStyle(fontSize: 15)),
                      ],
                    ),
                  ),
                  SizedBox(height: 15),

                  Divider(),

                  // SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          'Organiser',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 30,
                          ),
                        ),
                        SizedBox(width: 30),

                        Row(
                          children: [
                            Icon(Icons.compost_sharp, size: 40),
                            SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  textAlign: TextAlign.left,
                                  event.organizer,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                                SizedBox(child: Text(event.organizerInfo)),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 15),

                        Divider(),

                        SizedBox(height: 10),

                        Column(
                          children: [
                            Text(
                              'Tickets',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 30,
                              ),
                            ),

                            SizedBox(
                              child: ListView.separated(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                separatorBuilder: (context, index) =>
                                    SizedBox(height: 20),
                                itemCount: event.ticketTypes.length,
                                itemBuilder: (_, i) {
                                  return Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      color: isDark ? Colors.black : Colors.grey,
                                    ),
                                    child: ListTile(
                                      onTap: () {
                                        //----------------------------------------------------------------
                                      },
                                      title: Text(
                                        event.ticketTypes[i].name,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      subtitle: Text(
                                        event.ticketTypes[i].available == 0
                                            ? 'Tickets Not awailable'
                                            : 'Available tickets : ${event.ticketTypes[i].available}',
                                      ),
                                      trailing: Text(
                                        "${event.ticketTypes[i].price} \$",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  );
                                },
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
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(8),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              onPressed: () {
                navigatToBooking();
              },
              child: Text('Book Now', style: TextStyle(color: Colors.black)),
            ),
          ),
        ),
      ),
    );
  }
}
