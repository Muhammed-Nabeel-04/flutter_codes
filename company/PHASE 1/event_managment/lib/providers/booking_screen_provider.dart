import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event_managment/datas/data_model.dart';
// import 'package:event_managment/datas/dummy_data.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class BookingScreenProvider extends ChangeNotifier {

  void addBooking(BookingModel booking) {
    // bookings.add(booking);
    addtoFirebase(booking);
    notifyListeners();
  }

  Future<void> addtoFirebase(BookingModel booking) async {
    final User? user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return;
      }
    final uuid = user.uid;

    await FirebaseFirestore.instance
        .collection('users').doc(uuid)
        .collection('bookingdata')
        .doc(booking.id)
        .set(booking.toMap());
  }
}
