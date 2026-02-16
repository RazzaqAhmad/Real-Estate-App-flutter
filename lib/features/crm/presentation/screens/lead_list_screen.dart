import 'package:flutter/material.dart';

import 'package:real_estate_app/features/crm/presentation/widgets/leadcard.dart';

class LeadingListScreen extends StatefulWidget {
  const LeadingListScreen({super.key});

  @override
  State<LeadingListScreen> createState() => _LeadingListScreenState();
}

class _LeadingListScreenState extends State<LeadingListScreen> {
  int selectedIndex = 0;

  final List<String> tabs = ["All (24)", "Hot (8)", "Warm (12)", "Cold (4)"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Lead Management",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.add, color: Colors.white),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Container(
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(30),
                ),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: tabs.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: selectedIndex == index
                              ? Colors.blue
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          tabs[index],
                          style: TextStyle(
                            color: selectedIndex == index
                                ? Colors.white
                                : Colors.black54,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: ListView(
                  children: const [
                    LeadCard(
                      name: "Alex Thompson",
                      email: "alex.thompson@email.com",
                      interest: "Modern Loft Downtown",
                      lastContact: "2 hours ago",
                      budget: "\$3,000-\$3,500",
                      status: "Hot",
                      statusColor: Colors.green,
                    ),
                    LeadCard(
                      name: "Jessica Lee",
                      email: "jessica.lee@email.com",
                      interest: "Luxury Penthouse Suite",
                      lastContact: "1 day ago",
                      budget: "\$6,000-\$7,000",
                      status: "New",
                      statusColor: Colors.blue,
                    ),
                    LeadCard(
                      name: "Michael Brown",
                      email: "michael.brown@email.com",
                      interest: "Sunny Studio Apartment",
                      lastContact: "3 days ago",
                      budget: "\$2,500-\$3,000",
                      status: "Warm",
                      statusColor: Colors.orange,
                    ),
                    LeadCard(
                      name: "Michael Brown",
                      email: "michael.brown@email.com",
                      interest: "Sunny Studio Apartment",
                      lastContact: "3 days ago",
                      budget: "\$2,500-\$3,000",
                      status: "Warm",
                      statusColor: Colors.orange,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
