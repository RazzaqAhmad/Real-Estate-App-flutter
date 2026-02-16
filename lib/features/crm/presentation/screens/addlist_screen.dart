import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:real_estate_app/features/crm/presentation/widgets/buildamenitiesgrid.dart';
import 'package:real_estate_app/features/crm/presentation/widgets/buildpicturebox.dart';
import 'package:real_estate_app/features/widgets/my_elevatedbutton.dart';
import 'package:real_estate_app/features/widgets/my_textinputfield.dart';

class AddListScreen extends StatefulWidget {
  const AddListScreen({super.key});

  @override
  State<AddListScreen> createState() => _AddListScreenState();
}

class _AddListScreenState extends State<AddListScreen> {
  final List<String> items = [
    'Apartment',
    'House',
    'Condo',
    'Townhouse',
    'Villa',
  ];
  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Add New Listing',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Property Photos',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  PictureBox(
                    child: Icon(Icons.add_a_photo, color: Colors.blue),
                  ),
                  PictureBox(
                    child: Image.asset(
                      "assets/homelogo.png",
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[200],
                          child: const Icon(
                            Icons.broken_image,
                            color: Colors.grey,
                          ),
                        );
                      },
                    ),
                  ),
                  PictureBox(
                    child: Image.asset(
                      "assets/homelogo.png",
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 45,
                child: MyElevatedButton(
                  backgroundColor: Colors.white,
                  textColor: Colors.black,
                  height: 40,

                  text: "Uploads more photos",
                  onTap: () {},
                ),
              ),
              const SizedBox(height: 24),

              const SizedBox(height: 8),
              MyTextInputField(
                label: "Property Title",
                hint: "i.e Modern Loft Downtown1",
                borderRadius: 8,
              ),

              const SizedBox(height: 24),
              const Text(
                'Property Type',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              DropdownButtonHideUnderline(
                child: DropdownButton2<String>(
                  isExpanded: true,
                  hint: const Text('Select Type'),
                  items: items
                      .map((i) => DropdownMenuItem(value: i, child: Text(i)))
                      .toList(),
                  value: selectedValue,
                  onChanged: (v) => setState(() => selectedValue = v),
                  buttonStyleData: ButtonStyleData(
                    height: 50,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.black38),
                    ),
                  ),
                  dropdownStyleData: DropdownStyleData(
                    maxHeight: 200,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    offset: const Offset(0, -4),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              MyTextInputField(
                label: "Square Footage",
                hint: "i.e 1234",
                keyboardType: TextInputType.number,
                suffixIcon: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.arrow_drop_up, size: 18),
                    Icon(Icons.arrow_drop_down, size: 18),
                  ],
                ),
              ),

              const SizedBox(height: 24),
              MyTextInputField(
                label: "Price (Monthly Rent)",
                hint: "\$i.e 1500",
                keyboardType: TextInputType.number,
                borderRadius: 8,
              ),

              const SizedBox(height: 24),

              MyTextInputField(
                label: "Street Address",
                hint: "i.e 1234 Main Street",
                keyboardType: TextInputType.streetAddress,
                borderRadius: 8,
              ),
              const SizedBox(height: 8),

              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: MyTextInputField(
                      label: "City",
                      hint: "i.e. New York",
                      keyboardType: TextInputType.text,
                      borderRadius: 8,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: MyTextInputField(
                      label: "State",
                      hint: "i.e. NY",
                      keyboardType: TextInputType.text,
                      borderRadius: 8,
                    ),
                  ),

                  const SizedBox(width: 12),
                  Expanded(
                    child: MyTextInputField(
                      label: "Zip Code",
                      hint: "i.e. 12345",
                      keyboardType: TextInputType.number,
                      borderRadius: 8,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              const SizedBox(height: 8),
              MyTextInputField(
                label: "Description",
                hint: "Describe the property...",
                keyboardType: TextInputType.multiline,
                borderRadius: 8,
                padding: const EdgeInsets.only(bottom: 20),
              ),

              const SizedBox(height: 24),
              const Text(
                'Amenities',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              BuildAmenitiesGrid(
                amenities: [
                  "Wi-Fi",
                  "Air Conditioning",
                  "Heating",
                  "Washer/Dryer",
                  "Parking",
                  "Gym",
                  "Pool",
                  "Pet Friendly",
                ],
              ),
              const SizedBox(height: 24),

              const SizedBox(height: 8),
              MyTextInputField(
                label: "Availablity ",
                hint: "dd/mm/yyyy",
                keyboardType: TextInputType.datetime,
                borderRadius: 8,
              ),

              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    child: MyElevatedButton(
                      borderRadius: 10,
                      text: "Save Draft",
                      backgroundColor: Colors.white,
                      textColor: Colors.black,
                      border: Border.all(color: Colors.black38),
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: MyElevatedButton(
                      text: "Publish Listing",
                      onTap: () {},
                      backgroundColor: Colors.blue,
                      textColor: Colors.white,
                      border: Border.all(color: Colors.blue),
                      borderRadius: 10,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
