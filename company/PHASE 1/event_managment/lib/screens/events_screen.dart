import 'package:event_managment/datas/data_model.dart';
import 'package:event_managment/datas/dummy_data.dart';
import 'package:event_managment/providers/theme_provider.dart';
import 'package:event_managment/screens/event_details_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class EventsScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  final List<EventModel> featured = dummyTicket
      .where((p) => p.isFeatured == true)
      .toList();
  final List<EventModel> trending = dummyTicket
      .where((p) => p.istrending == true)
      .toList();

  void navigatetoDetails(int i) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => EventDetailsScreen(event: trending[i])),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {
              context.read<ThemeProvider>().toggle();
            },
            icon: isDark ? Icon(Icons.light_mode) : Icon(Icons.dark_mode),
          ),
          IconButton(
            onPressed: () {
              FirebaseAuth.instance.signOut();
              GoogleSignIn.instance.signOut();
            },
            icon: Icon(Icons.logout),
          ),
        ],

        backgroundColor: Colors.grey.withValues(alpha: 0.3),
        title: Text(
          'Exprore Events',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),

            Text(
              'Featured',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
            ),

            SizedBox(height: 10),
            SizedBox(
              height: 200,
              child: ListView.builder(
                itemCount: featured.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, i) {
                  return GestureDetector(
                    onTap: () => navigatetoDetails(i),
                    child: Container(
                      width: 300,
                      margin: EdgeInsets.only(right: 12),
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: ClipRRect(
                              borderRadius: BorderRadiusGeometry.circular(16),
                              child: Image.asset(
                                featured[i].imageUrl,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 5,
                            child: Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.4),
                              ),
                              child: Text(
                                featured[i].title,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 30),

            Divider(),
            SizedBox(height: 15),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Trending',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                ),
                SizedBox(height: 10),

                SizedBox(
                  height: 300,

                  child: ListView.separated(
                    separatorBuilder: (context, index) => SizedBox(height: 20),
                    itemCount: trending.length,
                    itemBuilder: (context, i) {
                      return GestureDetector(
                        onTap: () => navigatetoDetails(i),
                        child: Row(
                          children: [
                            SizedBox(
                              height: 70,
                              width: 90,
                              child: ClipRRect(
                                borderRadius: BorderRadiusGeometry.circular(8),
                                child: Image.asset(
                                  trending[i].imageUrl,
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                            SizedBox(width: 20),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  trending[i].title.toString(),
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,

                                  children: [
                                    Row(
                                      children: [
                                        Icon(Icons.location_on_outlined),
                                        Text(
                                          ' ${trending[i].city} ${trending[i].location}',
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 5),
                                    Row(
                                      children: [
                                        Icon(Icons.calendar_month),
                                        Text(
                                          ' ${DateFormat('E, d MMM y').format(trending[i].startTime)}',
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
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
    );
  }
}
