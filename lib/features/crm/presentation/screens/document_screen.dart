import 'package:flutter/material.dart';
import 'package:real_estate_app/features/widgets/my_elevatedbutton.dart';

class DocumentsScreen extends StatefulWidget {
  const DocumentsScreen({super.key});

  @override
  State<DocumentsScreen> createState() => _DocumentsScreenState();
}

class _DocumentsScreenState extends State<DocumentsScreen> {
  String selectedFilter = "All";

  final List<Map<String, dynamic>> documents = [
    {
      "title": "Blockchain Smart Contract",
      "subtitle": "Modern Loft - Alex Thompson",
      "status": "Signed & Verified",
      "date": "March 10, 2026",
      "action": "View Contract",
      "color": Colors.teal,
    },
    {
      "title": "Lease Agreement",
      "subtitle": "Penthouse Suite - Jessica Lee",
      "status": "Pending Signature",
      "date": "March 12, 2026",
      "action": "Send for Signature",
      "color": Colors.blue,
    },
    {
      "title": "Rental Application",
      "subtitle": "Studio Apartment - Michael Brown",
      "status": "Draft",
      "date": "March 14, 2026",
      "action": "Edit Draft",
      "color": Colors.grey,
    },
    {
      "title": "Property Inspection Report",
      "subtitle": "Victorian Home - Sarah Wilson",
      "status": "Completed",
      "date": "March 8, 2026",
      "action": "View Report",
      "color": Colors.grey,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Documents"),
        actions: [IconButton(icon: const Icon(Icons.add), onPressed: () {})],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: ["All", "Contracts", "Leases", "Signed"]
                  .map(
                    (filter) => Padding(
                      padding: const EdgeInsets.only(right: 10.0, left: 8),
                      child: ChoiceChip(
                        avatarBorder: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(40),
                        ),
                        selectedColor: const Color(0xFF2D68FF),
                        label: Text(filter),
                        selected: selectedFilter == filter,
                        onSelected: (val) {
                          setState(() {
                            selectedFilter = filter;
                          });
                        },
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: documents.length,
                itemBuilder: (context, index) {
                  final doc = documents[index];
                  return Card(
                    clipBehavior: Clip.antiAlias,
                    margin: const EdgeInsets.only(bottom: 16, top: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ListTile(
                            leading: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                color: doc['color'].withOpacity(0.2),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: doc["status"] == "Signed & Verified"
                                  ? Icon(
                                      Icons.check_circle,
                                      color: doc['color'],
                                    )
                                  : Icon(
                                      Icons.description,
                                      color: doc['color'],
                                    ),
                            ),
                            title: Text(
                              doc['title'],
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              doc['subtitle'],
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                          ),

                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Status: ${doc['status']}",
                                style: TextStyle(
                                  color: doc['color'],
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(doc['date']),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: 370,
                                child: MyElevatedButton(
                                  backgroundColor: doc['color'],
                                  text: doc["action"],
                                  onTap: () {},
                                ),
                              ),
                              SizedBox(
                                width: 50,
                                child: MyElevatedButton(
                                  icon: doc['status'] == "Signed & Verified"
                                      ? Icons.download_outlined
                                      : doc['status'] == "Pending Signature"
                                      ? Icons.edit
                                      : doc['status'] == "Draft"
                                      ? Icons.delete
                                      : doc['status'] == "Completed"
                                      ? Icons.share_rounded
                                      : Icons.visibility,
                                  backgroundColor: doc['color'],
                                  text: doc["action"],
                                  onTap: () {},
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
