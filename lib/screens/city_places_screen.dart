import 'package:flutter/material.dart';
import '../sample_data.dart';
import 'place_detail_screen.dart';

class CityPlacesScreen extends StatelessWidget {
  final String cityName;

  const CityPlacesScreen({super.key, required this.cityName});

  @override
  Widget build(BuildContext context) {
    final cityPlaces = popularPlaces.where((place) {
      return place.city.toLowerCase() == cityName.toLowerCase();
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text("$cityName Places"),
      ),
      body: cityPlaces.isEmpty
          ? const Center(
              child: Text("No places found for this city"),
            )
          : ListView.builder(
              itemCount: cityPlaces.length,
              itemBuilder: (context, index) {
                final place = cityPlaces[index];
                return ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      place.image,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(place.name),
                  subtitle: Text(place.location),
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
    );
  }
}