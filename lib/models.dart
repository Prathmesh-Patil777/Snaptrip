class Place {
  final String name;
  final String image;
  final String description;
  final String location;
  final String city;
  final String price;
  final String category;
  final List<Hotel> hotels;

  Place({
    required this.name,
    required this.image,
    required this.description,
    required this.location,
    required this.city,
    required this.price,
    required this.category,
    required this.hotels,
  });
}

class Hotel {
  final String name;
  final String website;
  final String type;
  final String price;
  

  Hotel({
    required this.name,
    required this.website,
    required this.type,
    required this.price,
    
  });
}

class ChatMessage {
  final String text;
  final bool isUser;

  ChatMessage({required this.text, required this.isUser});
}

