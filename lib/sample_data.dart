import 'models.dart';

final List<String> topCities = [
  "Mumbai",
  "Hyderabad",
  "Jaipur",
  "Ladakh",
  "Manali",
 
];
final List<Map<String, String>> categories = [
  {"emoji": "🏖️", "name": "Beach"},
  {"emoji": "⛰️", "name": "Mountain"},
  {"emoji": "🌲", "name": "Forests"},
  {"emoji": "🏰", "name": "Forts"},
  {"emoji": "🏕️", "name": "Camping"},
  {"emoji": "🏙️", "name": "City"},
];

final List<Place> popularPlaces = [
  // ================= BEACH =================
  Place(
    name: "Goa Beach Escape",
    image: "https://images.unsplash.com/photo-1507525428034-b723cf961d3e",
    description: "Goa is famous for beaches, nightlife, seafood, and water sports.",
    location: "Goa, India",
    city: "Goa",
    price: "₹4,999",
    category: "Beach",
    hotels: [
      Hotel(name: "Goa Paradise Resort", website: "https://www.booking.com/", type: "Hotel", price: "₹2,500/night"),
      Hotel(name: "Beach Stay Motel", website: "https://www.agoda.com/", type: "Motel", price: "₹1,800/night"),
    ],
  ),
  Place(
    name: "Juhu Beach",
    image: "https://images.unsplash.com/photo-1500375592092-40eb2168fd21",
    description: "A popular beach in Mumbai known for sunset views and street food.",
    location: "Mumbai, Maharashtra, India",
    city: "Mumbai",
    price: "₹3,999",
    category: "Beach",
    hotels: [
      Hotel(name: "Juhu Sea View", website: "https://www.booking.com/", type: "Hotel", price: "₹3,000/night"),
      Hotel(name: "Beachline Stay", website: "https://www.agoda.com/", type: "Motel", price: "₹2,100/night"),
    ],
  ),

  // ================= CITY =================
  Place(
    name: "Mumbai City Lights",
    image: "https://images.unsplash.com/photo-1567157577867-05ccb1388e66",
    description: "Mumbai is known for Marine Drive, Bollywood, and street food.",
    location: "Mumbai, Maharashtra, India",
    city: "Mumbai",
    price: "₹6,299",
    category: "City",
    hotels: [
      Hotel(name: "The Nautilus Mumbai", website: "https://www.booking.com/", type: "Hotel", price: "₹4,000/night"),
      Hotel(name: "Night City Stay", website: "https://www.agoda.com/", type: "Motel", price: "₹2,200/night"),
    ],
  ),
  Place(
    name: "Hyderabad Charminar Tour",
    image: "https://images.unsplash.com/photo-1599661046289-e31897846e41",
    description: "Hyderabad is famous for Charminar, biryani, pearls, and heritage.",
    location: "Hyderabad, Telangana, India",
    city: "Hyderabad",
    price: "₹5,799",
    category: "City",
    hotels: [
      Hotel(name: "Pearl Residency", website: "https://www.booking.com/", type: "Hotel", price: "₹2,900/night"),
      Hotel(name: "Old City Motel", website: "https://www.agoda.com/", type: "Motel", price: "₹1,900/night"),
    ],
  ),

  // ================= FORTS =================
  Place(
    name: "Jaipur Royal Trip",
    image: "https://images.unsplash.com/photo-1599661046289-e31897846e41",
    description: "Jaipur is famous for forts, palaces, shopping, and culture.",
    location: "Jaipur, Rajasthan, India",
    city: "Jaipur",
    price: "₹5,499",
    category: "Forts",
    hotels: [
      Hotel(name: "Royal Palace Hotel", website: "https://www.booking.com/", type: "Hotel", price: "₹3,200/night"),
      Hotel(name: "Jaipur Budget Stay", website: "https://www.makemytrip.com/", type: "Motel", price: "₹1,700/night"),
    ],
  ),
  Place(
    name: "Mehrangarh Fort",
    image: "https://images.unsplash.com/photo-1477587458883-47145ed94245",
    description: "One of the largest forts in India with stunning architecture.",
    location: "Jodhpur, Rajasthan, India",
    city: "Jodhpur",
    price: "₹5,299",
    category: "Forts",
    hotels: [
      Hotel(name: "Blue City Palace", website: "https://www.booking.com/", type: "Hotel", price: "₹3,000/night"),
      Hotel(name: "Fort View Stay", website: "https://www.agoda.com/", type: "Motel", price: "₹1,900/night"),
    ],
  ),

  // ================= MOUNTAIN =================
  Place(
    name: "Ladakh Adventure",
    image: "https://images.unsplash.com/photo-1626621341517-bbf3d9990a23",
    description: "Ladakh is famous for scenic mountains, monasteries, and road trips.",
    location: "Ladakh, India",
    city: "Ladakh",
    price: "₹8,999",
    category: "Mountain",
    hotels: [
      Hotel(name: "Snow Peak Camp", website: "https://www.booking.com/", type: "Hotel", price: "₹3,800/night"),
      Hotel(name: "Mountain Motel Ladakh", website: "https://www.agoda.com/", type: "Motel", price: "₹2,400/night"),
    ],
  ),
  Place(
    name: "Manali Nature Trip",
    image: "https://images.unsplash.com/photo-1626621341517-bbf3d9990a23",
    description: "Manali is perfect for snow views, honeymoon trips, and adventure.",
    location: "Manali, Himachal Pradesh, India",
    city: "Manali",
    price: "₹7,499",
    category: "Mountain",
    hotels: [
      Hotel(name: "Snow Valley Hotel", website: "https://www.booking.com/", type: "Hotel", price: "₹3,500/night"),
      Hotel(name: "Manali View Motel", website: "https://www.agoda.com/", type: "Motel", price: "₹2,100/night"),
    ],
  ),
  Place(
    name: "Gangtok Hills",
    image: "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee",
    description: "Gangtok offers mountains, monasteries, ropeways, and scenic beauty.",
    location: "Gangtok, Sikkim, India",
    city: "Gangtok",
    price: "₹7,199",
    category: "Mountain",
    hotels: [
      Hotel(name: "Sikkim Hill Resort", website: "https://www.booking.com/", type: "Hotel", price: "₹3,100/night"),
      Hotel(name: "Cloud View Motel", website: "https://www.agoda.com/", type: "Motel", price: "₹2,000/night"),
    ],
  ),

  // ================= FORESTS =================
  Place(
    name: "Jim Corbett Safari",
    image: "https://images.unsplash.com/photo-1448375240586-882707db888b",
    description: "A beautiful forest getaway with jungle safari and wildlife.",
    location: "Nainital, Uttarakhand, India",
    city: "Nainital",
    price: "₹6,499",
    category: "Forests",
    hotels: [
      Hotel(name: "Jungle Safari Resort", website: "https://www.booking.com/", type: "Hotel", price: "₹3,200/night"),
      Hotel(name: "Forest View Motel", website: "https://www.agoda.com/", type: "Motel", price: "₹2,000/night"),
    ],
  ),
  Place(
    name: "Wayanad Green Escape",
    image: "https://images.unsplash.com/photo-1441974231531-c6227db76b6e",
    description: "Wayanad is known for greenery, waterfalls, and forest views.",
    location: "Wayanad, Kerala, India",
    city: "Wayanad",
    price: "₹5,999",
    category: "Forests",
    hotels: [
      Hotel(name: "Green Leaf Resort", website: "https://www.booking.com/", type: "Hotel", price: "₹2,900/night"),
      Hotel(name: "Nature Stay Wayanad", website: "https://www.agoda.com/", type: "Motel", price: "₹1,900/night"),
    ],
  ),

  // ================= CAMPING =================
  Place(
    name: "Rishikesh Camp Adventure",
    image: "https://images.unsplash.com/photo-1500534314209-a25ddb2bd429",
    description: "Rishikesh is perfect for riverside camping and adventure sports.",
    location: "Rishikesh, Uttarakhand, India",
    city: "Rishikesh",
    price: "₹4,599",
    category: "Camping",
    hotels: [
      Hotel(name: "River Camp Resort", website: "https://www.booking.com/", type: "Camp", price: "₹2,500/night"),
      Hotel(name: "Adventure Tent Stay", website: "https://www.agoda.com/", type: "Camp", price: "₹1,800/night"),
    ],
  ),
  Place(
    name: "Spiti Valley Camping",
    image: "https://images.unsplash.com/photo-1501785888041-af3ef285b470",
    description: "Spiti is ideal for mountain camping and stargazing.",
    location: "Spiti, Himachal Pradesh, India",
    city: "Spiti",
    price: "₹7,899",
    category: "Camping",
    hotels: [
      Hotel(name: "Spiti Camp Base", website: "https://www.booking.com/", type: "Camp", price: "₹3,500/night"),
      Hotel(name: "Tent Valley Stay", website: "https://www.agoda.com/", type: "Camp", price: "₹2,200/night"),
    ],
  ),
];