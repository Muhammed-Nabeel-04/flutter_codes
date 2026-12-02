import 'package:attendance_check_in/providers/location_provider.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class MapWidget extends StatelessWidget {
  final bool intractive;

  const MapWidget({super.key, this.intractive = false});

  @override
  Widget build(BuildContext context) {
    final loc = context.watch<LocationProvider>();
    final office = LatLng(
      LocationProvider.officeLatitude,
      LocationProvider.officeLogitude,
    );
    final me = loc.position == null
        ? null
        : LatLng(loc.position!.latitude, loc.position!.longitude);
    final far = (loc.distance ?? 0) > 30;

    return FlutterMap(
      key: ValueKey(me),
      options: MapOptions(
        initialCenter: office,
        initialZoom: 16,
        initialCameraFit: (me != null && far)
            ? CameraFit.bounds(
                bounds: LatLngBounds(office, me),
                padding: EdgeInsets.all(48),
              )
            : null,

        interactionOptions: InteractionOptions(
          flags: intractive ? InteractiveFlag.all : InteractiveFlag.none,
        ),
      ),

      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: "com.example.attendance_check_in",
        ),
        MarkerLayer(
          markers: [
            Marker(
              point: office,
              width: 44,
              height: 44,
              alignment: Alignment.topCenter,
              child: Icon(Icons.location_on, color: Colors.red, size: 44),
            ),

            if (me != null)
              Marker(
                point: me,
                width: 44,
                height: 44,
                alignment: Alignment.topCenter,
                child: Icon(
                  Icons.person_pin_circle,
                  color: Colors.blue,
                  size: 44,
                ),
              ),
          ],
        ),
      ],
    );
  }
}
