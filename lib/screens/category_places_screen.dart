import 'package:flutter/material.dart';
import '../sample_data.dart';
import 'place_detail_screen.dart';

class CategoryPlacesScreen extends StatelessWidget {
  final String categoryName;

  const CategoryPlacesScreen({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    final categoryPlaces = popularPlaces.where((place) {
      return place.category.toLowerCase() == categoryName.toLowerCase();
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text("$categoryName Places"),
      ),
      body: categoryPlaces.isEmpty
          ? const Center(
              child: Text("No places found for this category"),
            )
          : ListView.builder(
              itemCount: categoryPlaces.length,
              itemBuilder: (context, index) {
                final place = categoryPlaces[index];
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