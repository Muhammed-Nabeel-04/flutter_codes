class DataModel {
  final int? id;
  final String date;
  final DateTime checkin;
  final DateTime? checkout;
  final String imagePath;
  final double latitude;
  final double longitude;

  DataModel({
    this.id,
    required this.date,
    required this.checkin,
    this.checkout,
    required this.imagePath,
    required this.latitude,
    required this.longitude,
  });

  Duration? get worked => checkout?.difference(checkin);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
      'checkin': checkin.toIso8601String(),
      'checkout': checkout?.toIso8601String(),
      'imagePath': imagePath,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  factory DataModel.fromMap(Map<String, dynamic> m) {
    return DataModel(
      id: m['id'] as int?,
      date: m['date'] as String,
      checkin: DateTime.parse(m['checkin'] as String),
      checkout: m['checkout'] == null
          ? null
          : DateTime.parse(m['checkout'] as String),
      imagePath: m['imagePath'] as String,
      latitude: (m['latitude'] as num).toDouble(),
      longitude: (m['longitude'] as num).toDouble(),
    );
  }


  List<DataModel> records = [];

  // DataModel withCheckout(DateTime chout) => DataModel(
  //   id: id,
  //   date: date,
  //   checkin: checkin,
  //   checkout: chout,
  //   imagePath: imagePath,
  //   latitude: latitude,
  //   longitude: longitude,
  // );
}
