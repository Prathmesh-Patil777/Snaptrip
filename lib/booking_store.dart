class BookingItem {
  final String placeName;
  final String location;
  final String image;
  final String date;
  final String people;
  final String price;

  BookingItem({
    required this.placeName,
    required this.location,
    required this.image,
    required this.date,
    required this.people,
    required this.price,
  });
}

class BookingStore {
  static List<BookingItem> bookings = [];
}