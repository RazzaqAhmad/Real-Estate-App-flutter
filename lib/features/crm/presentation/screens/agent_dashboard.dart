import 'package:flutter/material.dart';
import 'package:real_estate_app/features/crm/presentation/screens/addlist_screen.dart';
import 'package:real_estate_app/features/crm/presentation/screens/analytics_screen.dart';
import 'package:real_estate_app/features/crm/presentation/screens/document_screen.dart';
import 'package:real_estate_app/features/crm/presentation/screens/lead_list_screen.dart';
import 'package:real_estate_app/features/crm/presentation/widgets/buildactioncard.dart';
import 'package:real_estate_app/features/crm/presentation/widgets/buildheader.dart';
import 'package:real_estate_app/features/crm/presentation/widgets/buildleaditem.dart';
import 'package:real_estate_app/features/crm/presentation/widgets/buildsection.dart';
import 'package:real_estate_app/features/crm/presentation/widgets/buildscheduleitem.dart';

class AgentDashboardScreen extends StatelessWidget {
  const AgentDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            BuildHeader(name: "Razzaq Ahmad"),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),

                  BuildSectionHeader(
                    title: "Today's Schedule",
                    action: "View All",
                  ),
                  const SizedBox(height: 16),
                  BuildScheduleItem(
                    icon: Icons.videocam_rounded,
                    title: "Video Tour - Modern Loft",
                    subtitle: "11:00 AM • John Smith",
                    badge: "In 30m",
                    iconColor: const Color(0xFF2563EB),
                    bgColor: const Color(0xFFEFF6FF),
                  ),
                  BuildScheduleItem(
                    icon: Icons.home_work_rounded,
                    title: "In-Person Tour - Penthouse",
                    subtitle: "2:00 PM • Emily Davis",
                    badge: null,
                    iconColor: Colors.blueGrey,
                    bgColor: const Color(0xFFF8FAFC),
                  ),
                  BuildScheduleItem(
                    icon: Icons.description_rounded,
                    title: "Contract Signing - Studio",
                    subtitle: "4:30 PM • Michael Brown",
                    badge: null,
                    iconColor: Colors.blueGrey,
                    bgColor: const Color(0xFFF8FAFC),
                  ),

                  const SizedBox(height: 32),

                  BuildSectionHeader(title: "Recent Leads", action: "Manage"),
                  const SizedBox(height: 16),
                  BuildLeadItem(
                    name: "Alex Thompson",
                    sub: "Interested in Modern Loft",
                    label: "Hot",
                    labelBg: const Color(0xFFF0FDF4),
                    labelText: const Color(0xFF166534),
                  ),
                  BuildLeadItem(
                    name: "Jessica Lee",
                    sub: "Requested info on Penthouse",
                    label: "New",
                    labelBg: const Color(0xFFEFF6FF),
                    labelText: const Color(0xFF2563EB),
                  ),

                  const SizedBox(height: 32),

                  const Text(
                    "Quick Actions",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.4,
                    children: [
                      BuildActionCard(
                        icon: Icons.add,
                        label: "Add Listing",
                        bgColor: const Color(0xFFEFF6FF),
                        iconColor: const Color(0xFF2563EB),
                        ontap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AddListScreen(),
                            ),
                          );
                        },
                      ),
                      BuildActionCard(
                        icon: Icons.people_outline,
                        label: "View Leads",
                        bgColor: const Color(0xFFF8FAFC),
                        iconColor: Colors.blueGrey,
                        ontap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LeadingListScreen(),
                            ),
                          );
                        },
                      ),
                      BuildActionCard(
                        icon: Icons.bar_chart_rounded,
                        label: "Analytics",
                        bgColor: const Color(0xFFF8FAFC),
                        iconColor: Colors.blueGrey,
                        ontap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AnalyticsScreen(),
                            ),
                          );
                        },
                      ),
                      BuildActionCard(
                        icon: Icons.article_outlined,
                        label: "Documents",
                        bgColor: const Color(0xFFF8FAFC),
                        iconColor: Colors.blueGrey,
                        ontap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const DocumentsScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
