import 'package:flutter/material.dart';
import 'package:real_estate_app/features/crm/presentation/widgets/buildstatecard.dart';

class BuildHeader extends StatelessWidget {
  final String? name;
  final String? profileImageUrl;

  const BuildHeader({super.key, this.name, this.profileImageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 60, left: 20, right: 20, bottom: 30),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2563EB), Color(0xFF0D9488)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Welcome back,",
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  Text(
                    '${name ?? "Agent"} 👋',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              CircleAvatar(
                radius: 25,
                backgroundColor: Colors.grey.shade200,
                backgroundImage: profileImageUrl != null
                    ? NetworkImage(profileImageUrl!)
                    : const AssetImage('assets/images/default_profile.png')
                          as ImageProvider,
              ),
            ],
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              BuildStateCard(label: "Active\nListings", name: "12"),
              BuildStateCard(label: "New Leads", name: "8"),
              BuildStateCard(label: "Tours\nToday", name: "3"),
            ],
          ),
        ],
      ),
    );
  }
}
