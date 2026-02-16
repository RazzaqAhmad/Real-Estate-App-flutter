import 'package:flutter/material.dart';
import 'package:real_estate_app/features/discovery/presentation/screens/mapviewscreen.dart';
import 'package:real_estate_app/features/discovery/presentation/widgets/buildcategorybar.dart';
import 'package:real_estate_app/features/discovery/presentation/widgets/propertycard.dart';

class SearchResultScreen extends StatefulWidget {
  final String type;
  final String bedrooms;
  final String bathrooms;
  final String vibe;
  final String commute;
  final Map<String, bool> amenities;

  const SearchResultScreen({
    super.key,
    required this.type,
    required this.bedrooms,
    required this.bathrooms,
    required this.vibe,
    required this.commute,
    required this.amenities,
  });

  @override
  State<SearchResultScreen> createState() => _SearchResultScreenState();
}

class _SearchResultScreenState extends State<SearchResultScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Search Results",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            Text(
              "142 properties found",
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: Column(
        children: [
          BuildCategoryBar(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MapViewScreen(),
                    ),
                  ),
                  child: PropertyCard(
                    title: "Modern Loft Downtown",
                    location: "Mission District",
                    price: "\$3,200/mo",
                    match: "95% Match",
                    beds: "2 Beds",
                    baths: "2 Baths",
                    sqft: "1,200 sqft",
                    imgUrl:
                        "https://images.unsplash.com/photo-1512917774080-9991f1c4c750?auto=format&fit=crop&w=600",
                  ),
                ),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MapViewScreen(),
                    ),
                  ),
                  child: PropertyCard(
                    title: "Sunny Studio Apartment",
                    location: "SOMA",
                    price: "\$2,800/mo",
                    match: "88% Match",
                    beds: "1 Bed",
                    baths: "1 Bath",
                    sqft: "850 sqft",
                    imgUrl:
                        "https://images.unsplash.com/photo-1493809842364-78817add7ffb?auto=format&fit=crop&w=600",
                  ),
                ),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MapViewScreen(),
                    ),
                  ),
                  child: PropertyCard(
                    title: "Luxury Penthouse Suite",
                    location: "Financial District",
                    price: "\$5,500/mo",
                    match: "Match Found",
                    beds: "3 Beds",
                    baths: "3 Baths",
                    sqft: "2,100 sqft",
                    imgUrl:
                        "https://images.unsplash.com/photo-1505691938895-1758d7feb511?auto=format&fit=crop&w=600",
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
