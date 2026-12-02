import 'package:attendance_check_in/providers/home_provider.dart';
import 'package:attendance_check_in/providers/location_provider.dart';
import 'package:geolocator/geolocator.dart';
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

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Check In',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 30,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),

      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(16),
              width: double.infinity,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(16),
              ),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${context.watch<HomeProvider>().formattedTime} ',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),

                  Text(
                    '${context.watch<HomeProvider>().fomattedDate} ',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            if (maap.locating)
              const CircularProgressIndicator()
            else if (maap.locationError != null)
              Column(
                children: [
                  Text(
                    maap.locationError!,
                    style: const TextStyle(color: Colors.red),
                  ),
                  TextButton(
                    onPressed: maap.deniedForever
                        ? Geolocator.openAppSettings
                        : maap.checkLocation,
                    child: Text(maap.deniedForever ? "Open settings" : 'Retry'),
                  ),
                ],
              )
            else if (maap.distance != null)
              Text(
                maap.inRange
                    ? 'Within range (${maap.distance!.round()} m)'
                    : 'You are ${maap.distance!.round()} m away',
                style: TextStyle(
                  color: maap.inRange ? Colors.green : Colors.red,
                ),
              ),
            ElevatedButton(
              onPressed: maap.inRange ? () {} : null,
              child: Text('Check In'),
            ),
          ],
        ),
      ),
    );
  }
}
