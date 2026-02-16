import 'package:flutter/material.dart';
import 'package:real_estate_app/features/discovery/presentation/screens/search_screen.dart';
import 'package:real_estate_app/features/discovery/presentation/widgets/propertycard.dart';

class BuyerHomeScreen extends StatefulWidget {
  const BuyerHomeScreen({super.key});

  @override
  State<BuyerHomeScreen> createState() => _BuyerHomeScreenState();
}

class _BuyerHomeScreenState extends State<BuyerHomeScreen> {
  int selectedCategoryIndex = 1;

  final List<String> categories = ["House", "Apartment", "Villa", "Office"];
  final List<IconData> categoryIcons = [
    Icons.home_rounded,
    Icons.apartment_rounded,
    Icons.account_balance_rounded,
    Icons.work_rounded,
  ];

  final List<Map<String, dynamic>> properties = [
    {
      "title": "Modern Loft Downtown",
      "location": "Mission District, San Francisco",
      "price": "\$3,200/mo",
      "match": "95%",
      "beds": "2",
      "baths": "2",
      "sqft": "1,200",
      "isTeal": false,
      "imgUrl":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQq25Q9sZvtWv8ZV1gG4MWYj5G4pRFjkLT_eQ&s",
    },
    {
      "title": "Sunny Studio Apartment",
      "location": "SOMA, San Francisco",
      "price": "\$2,800/mo",
      "match": "88%",
      "beds": "1",
      "baths": "1",
      "sqft": "850",
      "isTeal": true,
      "imgUrl": "https://images.unsplash.com/photo-1600585154340-be6161a56a0c",
    },
  ];

  late List<bool> liked;

  @override
  void initState() {
    super.initState();
    liked = List<bool>.filled(properties.length, false, growable: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),

              const SizedBox(height: 25),

              TextField(
                onSubmitted: (value) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AdvancedFiltersScreen(),
                    ),
                  );
                },
                decoration: InputDecoration(
                  hintText: "Search location, property...",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "AI Recommendations",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "See All",
                      style: TextStyle(color: Color(0xFF2D68FF)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              Column(
                children: List.generate(properties.length, (index) {
                  final property = properties[index];
                  return Stack(
                    children: [
                      PropertyCard(
                        title: property["title"] ?? "",
                        location: property["location"] ?? "",
                        price: property["price"] ?? "",
                        match: property["match"] ?? "",
                        beds: property["beds"] ?? "",
                        baths: property["baths"] ?? "",
                        sqft: property["sqft"],
                        imgUrl: property["imgUrl"].toString(),
                      ),

                      Positioned(
                        top: 8,
                        right: 8,
                        child: CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 18,
                          child: IconButton(
                            onPressed: () {
                              setState(() {
                                liked[index] = !liked[index];
                              });
                            },
                            icon: Icon(
                              liked[index]
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: liked[index] ? Colors.red : Colors.grey,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              ),

              const SizedBox(height: 25),

              const Text(
                "Categories",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(categories.length, (index) {
                    final isSelected = selectedCategoryIndex == index;
                    return Padding(
                      padding: const EdgeInsets.only(right: 15),
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedCategoryIndex = index;
                          });
                        },
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFFEBF2FF)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  color: isSelected
                                      ? const Color(0xFF2D68FF)
                                      : Colors.grey.shade200,
                                ),
                              ),
                              child: Icon(
                                categoryIcons[index],
                                color: isSelected
                                    ? const Color(0xFF2D68FF)
                                    : Colors.black54,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              categories[index],
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Location",
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Text(
                  "San Francisco, CA",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Icon(Icons.keyboard_arrow_down, size: 20),
              ],
            ),
          ],
        ),
        Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade200),
              ),
              padding: const EdgeInsets.all(8),
              child: const Icon(Icons.notifications_none_rounded),
            ),
            const SizedBox(width: 10),
            CircleAvatar(
              radius: 20,
              backgroundColor: Colors.grey.shade200,
              backgroundImage: const AssetImage('assets/images/razzaq.jpg'),
            ),
          ],
        ),
      ],
    );
  }
}
