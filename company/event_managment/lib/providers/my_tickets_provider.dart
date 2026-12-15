import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event_managment/datas/data_model.dart';
import 'package:event_managment/datas/dummy_data.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class MyTicketsProvider extends ChangeNotifier {
  bool isloading = false;
  String? errorMessage;

  List<BookingModel> get upcoming =>
      bookings.where((p) => p.status != 'cancelled').toList();

  List<BookingModel> get history =>
      bookings.where((p) => p.status == 'cancelled').toList();

  Future<void> loadbooking() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    final uuid = user.uid;

    isloading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final data = await FirebaseFirestore.instance
          .collection('users')
          .doc(uuid)
          .collection('bookingdata')
          .where('userId', isEqualTo: uuid)
          .get();

      bookings = data.docs
          .map((p) => BookingModel.fromMap(p.data(), p.id))
          .toList();

      bookings.sort((a, b) => a.eventDate.compareTo(b.eventDate));
    } catch (e) {
      errorMessage = e.toString();
    }
    isloading = false;
    notifyListeners();
  }

  Future<void> requestCancelation(BookingModel booking) async {
    try {
          final uuid = FirebaseAuth.instance.currentUser!.uid;

      await FirebaseFirestore.instance
          .collection('users')
          .doc(uuid)
          .collection('bookingdata')
          .doc(booking.id)
          .update({'status': 'cancelled'});
      await loadbooking();
    } catch (e) {
      errorMessage = e.toString();
      notifyListeners();
    }
  }
}
