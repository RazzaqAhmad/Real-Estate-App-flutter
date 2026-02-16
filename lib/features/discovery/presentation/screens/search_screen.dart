import 'package:flutter/material.dart';
import 'package:real_estate_app/features/discovery/presentation/screens/searchresult_screen.dart';

class AdvancedFiltersScreen extends StatefulWidget {
  const AdvancedFiltersScreen({super.key});

  @override
  _AdvancedFiltersScreenState createState() => _AdvancedFiltersScreenState();
}

class _AdvancedFiltersScreenState extends State<AdvancedFiltersScreen> {
  String selectedType = 'Apartment';
  String selectedBedrooms = '1+';
  String selectedBathrooms = '2+';
  String selectedVibe = 'Urban';
  String selectedCommute = 'Under 30 min';

  Map<String, bool> amenities = {
    'Parking': true,
    'Pet Friendly': true,
    'Gym': false,
    'Pool': false,
    'Balcony': false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, size: 20, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Advanced Filters",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLabel("Price Range"),
            _buildRangeInput("\$1,000"),
            SizedBox(height: 25),

            _buildLabel("Property Type"),
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              childAspectRatio: 3,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              physics: NeverScrollableScrollPhysics(),
              children: ['Apartment', 'House', 'Villa', 'Studio']
                  .map(
                    (type) => _buildSelectableButton(type, selectedType, (val) {
                      setState(() => selectedType = val);
                    }),
                  )
                  .toList(),
            ),
            SizedBox(height: 25),

            _buildLabel("Bedrooms"),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['Any', '1+', '2+', '3+', '4+']
                    .map(
                      (num) => Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: _buildSelectableButton(num, selectedBedrooms, (
                          val,
                        ) {
                          setState(() => selectedBedrooms = val);
                        }),
                      ),
                    )
                    .toList(),
              ),
            ),
            SizedBox(height: 25),

            _buildLabel("Bathrooms"),
            Row(
              children: ['Any', '1+', '2+', '3+']
                  .map(
                    (num) => Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: _buildSelectableButton(num, selectedBathrooms, (
                        val,
                      ) {
                        setState(() => selectedBathrooms = val);
                      }),
                    ),
                  )
                  .toList(),
            ),
            SizedBox(height: 25),

            _buildLabel("Square Footage"),
            _buildRangeInput("800"),
            SizedBox(height: 25),

            _buildLabel("Amenities"),
            ...amenities.keys.map((String key) {
              return Theme(
                data: ThemeData(unselectedWidgetColor: Colors.grey[300]),
                child: CheckboxListTile(
                  title: Text(
                    key,
                    style: TextStyle(color: Colors.blueGrey[700], fontSize: 15),
                  ),
                  value: amenities[key],
                  activeColor: Colors.teal,
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  onChanged: (bool? value) {
                    setState(() => amenities[key] = value!);
                  },
                ),
              );
            }),
            SizedBox(height: 25),

            _buildLabel("Neighborhood Vibe"),
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              childAspectRatio: 3,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              physics: NeverScrollableScrollPhysics(),
              children: ['Urban', 'Suburban', 'Quiet', 'Family']
                  .map(
                    (vibe) => _buildSelectableButton(vibe, selectedVibe, (val) {
                      setState(() => selectedVibe = val);
                    }),
                  )
                  .toList(),
            ),
            SizedBox(height: 25),

            _buildLabel("Commute Time (to work)"),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedCommute,
                  isExpanded: true,
                  items: ['Under 15 min', 'Under 30 min', 'Under 45 min']
                      .map(
                        (String value) =>
                            DropdownMenuItem(value: value, child: Text(value)),
                      )
                      .toList(),
                  onChanged: (val) => setState(() => selectedCommute = val!),
                ),
              ),
            ),
            SizedBox(height: 35),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        selectedType = 'Apartment';
                        amenities.updateAll((key, value) => false);
                      });
                    },
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 15),
                      side: BorderSide(color: Colors.grey[300]!),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text("Reset", style: TextStyle(color: Colors.black)),
                  ),
                ),
                SizedBox(width: 15),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SearchResultScreen(
                            type: selectedType,
                            bedrooms: selectedBedrooms,
                            bathrooms: selectedBathrooms,
                            vibe: selectedVibe,
                            commute: selectedCommute,
                            amenities: amenities,
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[600],
                      padding: EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      "Apply Filters",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Center(
              child: Text(
                "Advanced Search Filters",
                style: TextStyle(color: Colors.blueGrey[300], fontSize: 12),
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 5),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: Colors.blueGrey[800],
        ),
      ),
    );
  }

  Widget _buildRangeInput(String initialValue) {
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            initialValue: initialValue,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 15,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: const Color.fromARGB(255, 39, 37, 37),
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text("—", style: TextStyle(color: Colors.grey)),
        ),
        Container(
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            border: Border.all(color: const Color.fromARGB(255, 29, 28, 28)),
            borderRadius: BorderRadius.circular(10),
          ),
          child: TextField(
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 15,
              ),
              border: InputBorder.none,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSelectableButton(
    String label,
    String currentVal,
    Function(String) onTap,
  ) {
    bool isSelected = label == currentVal;
    return GestureDetector(
      onTap: () => onTap(label),
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue[50]?.withOpacity(0.4) : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey[200]!,
            width: 1.5,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.blue[700] : Colors.blueGrey[600],
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
