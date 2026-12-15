// class EventDetails {
//   final String organiser;
//   final String description;
//   final DateTime fromDate;
//   final DateTime toDate;
//   final double price;
//   final bool availability;

//   EventDetails({
//     required this.organiser,
//     required this.description,
//     required this.fromDate,
//     required this.toDate,
//     required this.price,
//     required this.availability,
//   });
// }

import 'package:cloud_firestore/cloud_firestore.dart';

class TicketType {
  final String name;
  final double price;
  final int available;
  TicketType({
    required this.name,
    required this.price,
    required this.available,
  });

  factory TicketType.fromMap(Map<String, dynamic> m) {
    return TicketType(
      name: m['name'] ?? '',
      price: m['price'] ?? '',
      available: m['available'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {'name': name, 'price': price, 'available': available};
  }
}

class EventModel {
  final String id;
  final String title;
  final String description;
  final String organizer;
  final String organizerInfo;
  final String imageUrl;
  final String location;
  final String city;
  final DateTime startTime;
  final DateTime endTime;
  final bool isFeatured;
  final bool istrending;
  final List<TicketType> ticketTypes;

  EventModel({
    required this.id,
    required this.title,
    required this.description,
    required this.organizer,
    required this.organizerInfo,
    required this.imageUrl,
    required this.location,
    required this.city,
    required this.startTime,
    required this.endTime,
    this.isFeatured = false,
    this.istrending = false,
    required this.ticketTypes,
  });

  factory EventModel.fromMap(Map<String, dynamic> m) {
    return EventModel(
      id: m['id'] ?? '',
      title: m['title'] ?? '',
      description: m['description'] ?? '',
      organizer: m['organizer'] ?? '',
      organizerInfo: m['organizerInfo'] ?? '',
      imageUrl: m['imageUrl'] ?? '',
      location: m['location'] ?? '',
      city: m['city'] ?? '',
      startTime: (m['startTime'] as Timestamp).toDate(),
      endTime: (m['endTime'] as Timestamp).toDate(),
      ticketTypes: m['ticketTypes'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'organizer': organizer,
      'organizerInfo': organizerInfo,
      'imageUrl': imageUrl,
      'location': location,
      'city': city,
      'startTime': startTime,
      'endTime': endTime,
      'ticketTypes': ticketTypes,
    };
  }
}

class BookingModel {
  final String id;
  final String userId;
  final String eventId;
  final String eventTitle;
  final DateTime eventDate;
  final String ticketType;
  final int quantity;
  final double totalPrice;
  final String? status;
  final DateTime bookedAt;

  BookingModel({
    required this.id,
    required this.userId,
    required this.eventId,
    required this.eventTitle,
    required this.eventDate,
    required this.ticketType,
    required this.quantity,
    required this.totalPrice,
    this.status,
    required this.bookedAt,
  });

  factory BookingModel.fromMap(Map<String, dynamic> m, String id) {
    return BookingModel(
      id: id,
      userId: m['userId'] ?? '',
      eventId: m['eventId'] ?? '',
      eventTitle: m['eventTitle'] ?? '',
      eventDate: (m['eventDate'] as Timestamp).toDate(),
      ticketType: m['ticketType'] ?? '',
      quantity: m['quantity'] ?? 1,
      totalPrice: (m['totalPrice'] ?? 0).toDouble(),
      status: m['status'] ?? 'confirmed',
      bookedAt: (m['bookedAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'eventId': eventId,
      'eventTitle': eventTitle,
      'eventDate': eventDate,
      'ticketType': ticketType,
      'quantity': quantity,
      'totalPrice': totalPrice,
      'status': status,
      'bookedAt': bookedAt,
    };
  }
}

class UserModel {
  final String id;
  final String email;

  UserModel({required this.id, required this.email});

  Map<String, dynamic> toMap() {
    return {'id': id, 'email': email};
  }

  factory UserModel.fromMap(Map<String, dynamic> m) {
    return UserModel(
      id: m['id'] ?? '',
      email: m['email'] ?? '',
    );
  }
}
