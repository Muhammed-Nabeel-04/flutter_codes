import 'package:attendance_check_in/history_screen.dart';
import 'package:attendance_check_in/map_screen.dart';
import 'package:attendance_check_in/providers/selfie_provider.dart';
import 'package:attendance_check_in/providers/home_provider.dart';
import 'package:attendance_check_in/providers/location_provider.dart';
import 'package:attendance_check_in/widgets/map_widget.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  const new({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    super.initState();
    context.read<HomeProvider>().startClock();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LocationProvider>().checkLocation();
    });
  }

  @override
  void dispose() {
    super.dispose();
    context.read<HomeProvider>().dispose();
  }

  @override
  Widget build(BuildContext context) {
    final maap = context.watch<LocationProvider>();
    final attendance = context.watch<SelfieProvider>();

    return Scaffold(
      backgroundColor: Colors.white12,
      appBar: AppBar(
        title: Text(
          'CHECK IN',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 30,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 17, 80, 109),
        actions: [
          IconButton(onPressed: ()=> Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoryScreen())), icon: Icon(Icons.history),
          
          )
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            children: [
              Container(
                height: 330,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: const Color.fromARGB(255, 43, 46, 54),
                ),
                child: Column(
                  // crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Your Current Location',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 23,
                            color: Colors.white,
                          ),
                        ),
                        Spacer(),
                        Icon(
                          Icons.location_history,
                          color: maap.inRange ? Colors.green : Colors.red,
                          size: 35,
                        ),
                      ],
                    ),
                    SizedBox(height: 10),

                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => FullMapScreen()),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadiusGeometry.circular(16),
                        child: SizedBox(
                          height: 200,
                          child: Stack(
                            children: [
                              // const AbsorbPointer(child: MapWidget()),
                              const Positioned.fill(child: MapWidget()),

                              const Positioned(
                                bottom: 10,
                                right: 10,
                                // left: 8,
                                child: Icon(Icons.fullscreen, size: 28),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 16),
                    if (maap.locating)
                      const CircularProgressIndicator()
                    else if (maap.locationError != null)
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            maap.locationError!,
                            style: const TextStyle(color: Colors.red),
                          ),
                          TextButton(
                            onPressed: maap.deniedForever
                                ? Geolocator.openAppSettings
                                : maap.checkLocation,
                            child: Text(
                              maap.deniedForever ? "Open settings" : 'Retry',
                            ),
                          ),
                        ],
                      )
                    else if (maap.distance != null)
                      Text(
                        maap.inRange
                            ? 'Distance: ${maap.distance!.round()} m'
                            : 'You are ${maap.distance!.round()} m away',
                        style: TextStyle(
                          color: maap.inRange ? Colors.green : Colors.red,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                  ],
                ),
              ),
              SizedBox(height: 10),

              Container(
                padding: const EdgeInsets.all(16),
                width: double.infinity,
                height: 120,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 43, 46, 54),
                  borderRadius: BorderRadius.circular(16),
                ),

                child: Consumer<HomeProvider>(
                  builder: (context, value, child) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${value.formattedTime} ',
                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),

                        Text(
                          '${value.fomattedDate} ',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              SizedBox(height: 10),

              Container(
                padding: const EdgeInsets.all(16),
                width: double.infinity,
                // height: 250,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 43, 46, 54),
                  borderRadius: BorderRadius.circular(16),
                ),

                child: Column(
                  children: [
                   

                    // if (attendance.today != null)
                    //   Text(
                    //     'Checked in at ${DateFormat('hh:mm a').format(attendance.today!.checkin)}',
                    //   )
                    // else
                      // -------------------------------------------------------------


                      Text(
                        'Work day: ${DateFormat('EEE, d MMM yyyy').format(attendance.workDate)}',
                      ),

                    if (attendance.openRecord != null) ...[
                      Text(
                        'Checked in at ${DateFormat('hh:mm:ss a').format(attendance.openRecord!.checkin)}',
                      ),
                      ElevatedButton(
                        onPressed: attendance.checkOut,
                        child: Text('Check Out'),
                      ),
                    ] else ...[
                      GestureDetector(
                        onTap: attendance.takeSelfie,
                        child: CircleAvatar(
                          radius: 60,
                          backgroundImage: attendance.selfie != null
                              ? FileImage(attendance.selfie!)
                              : null,
                          child: attendance.selfie == null
                              ? const Icon(Icons.camera_alt)
                              : null,
                        ),
                      ),
                      TextButton(
                      onPressed: attendance.takeSelfie,
                      child: Text(
                        attendance.selfie == null ? 'Take selfie' : 'Retake',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),

                      ElevatedButton(
                        onPressed: (maap.inRange && attendance.selfie != null)
                            ? () async {
                                // final path = await attendance.saveSelfie();
                                // final time = DateTime.now();
                                final pos = maap.position!;
                                final ok = await attendance.checkIn(
                                  pos.latitude,
                                  pos.longitude,
                                );

                                // debugPrint('CHECK-IN: $time | $path | ${maap.position}');
                                attendance.clearSelfie();

                                if (!context.mounted) return;

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      ok
                                          ? 'Checked - In'
                                          : 'Could not check in',
                                    ),
                                  ),
                                );
                              }
                            : null,
                        child: Text('Check In'),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
