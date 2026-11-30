import 'package:flutter/material.dart';
import '../sample_data.dart';
import '../widgets.dart';
import 'place_detail_screen.dart';
import 'NotificationScreen.dart';
import 'category_places_screen.dart';
import 'city_places_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cityImages = [
      "https://images.unsplash.com/photo-1595658658481-d53d3f999875",
      "https://images.unsplash.com/photo-1599661046289-e31897846e41",
      "https://images.unsplash.com/photo-1595658658481-d53d3f999875",
      "https://images.unsplash.com/photo-1587474260584-136574528ed5",
      "https://images.unsplash.com/photo-1626621341517-bbf3d9990a23",
    ];

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 62,
        titleSpacing: 14,
        title: Row(
          children: [
            const CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage(
                "https://cdn-icons-png.flaticon.com/512/201/201623.png",
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              "SnapTrip",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Spacer(),
           IconButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const NotificationScreen(),
      ),
    );
  },
  icon: const Icon(Icons.notifications_none, size: 24),
),
          ],
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          children: [
            RichText(
              text: const TextSpan(
                style: TextStyle(color: Colors.black),
                children: [
                  TextSpan(
                    text: "Explore Amazing ",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 20,
                    ),
                  ),
                  TextSpan(
                    text: "Destinations!",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.orange,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              "Where would you like to visit?",
              style: TextStyle(fontSize: 14.5, color: Colors.black54),
            ),
            const SizedBox(height: 16),

            // Top Cities
            SizedBox(
              height: 88,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: topCities.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 14),
                    child: CircleCityItem(
                      image: cityImages[index],
                      title: topCities[index],
                      onTap: () { Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => CityPlacesScreen(
        cityName: topCities[index],
      ),
    ),
  );},
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            _sectionHeader("Popular Destinations"),

            const SizedBox(height: 12),

            SizedBox(
              height: 180,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: popularPlaces.length,
                itemBuilder: (context, index) {
                  final place = popularPlaces[index];
                  return PopularPlaceCard(
                    place: place,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PlaceDetailScreen(place: place),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 22),

            _sectionHeader("Choose Category"),

            const SizedBox(height: 12),

           Wrap(
  spacing: 10,
  runSpacing: 10,
  children: categories.map((cat) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CategoryPlacesScreen(
              categoryName: cat["name"]!,
            ),
          ),
        );
      },
      child: CategoryChip(
        emoji: cat["emoji"]!,
        label: cat["name"]!,
      ),
    );
  }).toList(),
),

            const SizedBox(height: 22),

            const Text(
              "Set Your Destination And Explore The Earth",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 12),

         GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlaceDetailScreen(
          place: popularPlaces[0],
        ),
      ),
    );
  },
  child: Container(
    height: 120,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(18),
      image: const DecorationImage(
        image: NetworkImage(
          "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee",
        ),
        fit: BoxFit.cover,
      ),
    ),
  ),
),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const Text(
          "",
          style: TextStyle(color: Colors.blue, fontSize: 14),
        )
      ],
    );
  }
}