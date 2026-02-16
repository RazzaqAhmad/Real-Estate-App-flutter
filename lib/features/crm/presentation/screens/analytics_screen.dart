import 'package:flutter/material.dart';
import 'package:real_estate_app/features/crm/presentation/widgets/buildbarchart.dart';
import 'package:real_estate_app/features/crm/presentation/widgets/buildlisttile.dart';
import 'package:real_estate_app/features/crm/presentation/widgets/buildprogressrow.dart';
import 'package:real_estate_app/features/crm/presentation/widgets/statecard.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),
      appBar: AppBar(
        title: const Text("Analytics"),
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _chip("This Month", true),
                  const SizedBox(width: 8),
                  _chip("Last Month", false),
                  const SizedBox(width: 8),
                  _chip("This Year", false),
                ],
              ),

              const SizedBox(height: 20),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.6,
                children: [
                  StatCard(
                    title: "Total Views",
                    value: "1,248",
                    change: "+12% vs last month",
                    color: Colors.blue,
                  ),
                  StatCard(
                    title: "New Leads",
                    value: "24",
                    change: "+8% vs last month",
                    color: Colors.teal,
                  ),
                  StatCard(
                    title: "Tours Booked",
                    value: "18",
                    change: "+15% vs last month",
                    color: Colors.purple,
                  ),
                  StatCard(
                    title: "Contracts Signed",
                    value: "5",
                    change: "+25% vs last month",
                    color: Colors.orange,
                  ),
                ],
              ),

              SizedBox(height: 24),

              Text(
                "Views Over Time",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 16),

              BarChartWidget(),

              SizedBox(height: 24),

              const Text(
                "Top Performing Listings",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 12),

              ListingTile(
                title: "Modern Loft",
                views: "342 views",
                isTop: true,
              ),
              ListingTile(title: "Penthouse Suite", views: "289 views"),
              ListingTile(title: "Studio Apartment", views: "256 views"),

              const SizedBox(height: 24),

              const Text(
                "Lead Conversion Rate",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 12),

              const ProgressRow(
                label: "Views to Leads",
                value: 0.019,
                percentText: "1.9%",
                color: Colors.blue,
              ),
              const ProgressRow(
                label: "Leads to Tours",
                value: 0.75,
                percentText: "75%",
                color: Colors.teal,
              ),
              const ProgressRow(
                label: "Tours to Contracts",
                value: 0.28,
                percentText: "28%",
                color: Colors.purple,
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _chip(String text, bool selected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? Colors.blue : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: selected ? Colors.white : Colors.black54,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
