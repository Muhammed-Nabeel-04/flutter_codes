import 'package:event_managment/datas/data_model.dart';

List<EventModel> dummyTicket = [
  EventModel(
    id: 'e1',
    title: 'Dancing ceremony 2026',
    description: 'A full day concert of Dancing, the best in the world, greatest dancers in the world',
    organizer: 'kerala dancing community',
    organizerInfo: 'Community of dancing across kerala',
    imageUrl: 'assets/images/dance.jpeg',
    location: 'calicut',
    city: 'Kozikode',
    startTime: DateTime(2026, 12, 20, 9, 30),
    endTime: DateTime(2026, 12, 20, 17, 0),
    ticketTypes: [
      TicketType(name: 'Standard', price: 499, available: 120),
      TicketType(name: 'Premium', price: 999, available: 20),
    ],
    isFeatured: true,
    istrending: true
  ),

  EventModel(
    id: 'e2',
    title: 'sunset Music',
    description: 'Live band perfomance on the beach with food stalls',
    organizer: 'Beat events',
    organizerInfo: 'Organisers put live music events from since 2018',
    imageUrl: 'assets/images/sunset Music.webp',
    location: 'Malappuram',
    city: 'perinthalmanna',
    startTime: DateTime(2026, 12, 27, 10, 30),
    endTime: DateTime(2026, 12, 27, 12, 30),
    ticketTypes: [
      TicketType(name: 'Standard', price: 1999, available: 5),
      TicketType(name: 'Premium', price: 2499, available: 8),
    ],
    isFeatured: true,
    istrending: true
  ),
];


  List<BookingModel> bookings = [];

