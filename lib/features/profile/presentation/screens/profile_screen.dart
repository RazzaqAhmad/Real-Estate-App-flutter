import 'package:flutter/material.dart';
import 'package:real_estate_app/features/auth/presentation/screens/login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const _HeaderSection(),
            const SizedBox(height: 16),

            _sectionTitle("Account Information"),

            const _InfoTile(
              icon: Icons.person_outline,
              title: "Full Name",
              subtitle: "Razzaq Ahmad",
            ),
            const _InfoTile(
              icon: Icons.email_outlined,
              title: "Email",
              subtitle: "razzaqahmad1234@email.com",
            ),
            const _InfoTile(
              icon: Icons.phone_outlined,
              title: "Phone",
              subtitle: "+923467512244",
            ),

            const SizedBox(height: 16),
            _sectionTitle("Preferences"),

            const _SwitchTile(
              icon: Icons.notifications_outlined,
              title: "Push Notifications",
              value: true,
            ),
            const _SwitchTile(
              icon: Icons.mail_outline,
              title: "Email Updates",
              value: true,
            ),
            const _SwitchTile(
              icon: Icons.location_on_outlined,
              title: "Location Services",
              value: true,
            ),

            const SizedBox(height: 16),
            _sectionTitle("Saved Searches"),

            const _SavedSearchTile(
              title: "Mission District Apartments",
              subtitle: "\$2,500-3,500 • 1-2 Beds",
            ),
            const _SavedSearchTile(
              title: "SOMA Studios",
              subtitle: "\$2,000-3,000 • Studio",
            ),

            const SizedBox(height: 16),
            _sectionTitle("Account Actions"),

            const _ActionTile(
              icon: Icons.lock_outline,
              title: "Change Password",
            ),
            const _ActionTile(
              icon: Icons.help_outline,
              title: "Help & Support",
            ),
            _LogoutTile(() {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return LoginScreen();
                  },
                ),
              );
            }),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  static Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }
}

class _HeaderSection extends StatelessWidget {
  const _HeaderSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 50, bottom: 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff2D68FF), Color(0xff00AEEF)],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Spacer(),
                //  Icon(Icons.arrow_back_ios, color: Colors.white),
                Icon(Icons.settings_outlined, color: Colors.white),
              ],
            ),
          ),

          const SizedBox(height: 16),
          CircleAvatar(
            radius: 42,
            child: ClipOval(
              child: Image.asset(
                "assets/images/razzaq.jpg",
                height: 84.5,
                width: 84.5,
                fit: BoxFit.cover,
                filterQuality: FilterQuality.high,
                scale: 1.0,
              ),
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            "Razzaq Ahmad",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          const Text(
            "razzaqahmad1234@email.com",
            style: TextStyle(color: Colors.white70),
          ),

          const SizedBox(height: 12),

          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xff2D68FF),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text("Edit Profile"),
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _InfoTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return _card(
      child: ListTile(
        leading: Icon(icon, color: Colors.grey),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Text(
          "Edit",
          style: TextStyle(color: Color(0xff2D68FF)),
        ),
      ),
    );
  }
}

class _SwitchTile extends StatefulWidget {
  final IconData icon;
  final String title;
  final bool value;

  const _SwitchTile({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  State<_SwitchTile> createState() => _SwitchTileState();
}

class _SwitchTileState extends State<_SwitchTile> {
  late bool val;

  @override
  void initState() {
    val = widget.value;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return _card(
      child: ListTile(
        leading: Icon(widget.icon, color: Colors.grey),
        title: Text(widget.title),
        trailing: Switch(value: val, onChanged: (v) => setState(() => val = v)),
      ),
    );
  }
}

class _SavedSearchTile extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SavedSearchTile({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return _card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Text(
          "Edit",
          style: TextStyle(color: Color(0xff2D68FF)),
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String title;

  const _ActionTile({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return _card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}

class _LogoutTile extends StatelessWidget {
  final VoidCallback? ontap;
  const _LogoutTile(this.ontap);

  @override
  Widget build(BuildContext context) {
    return _card(
      child: ListTile(
        onTap: ontap,
        leading: const Icon(Icons.logout, color: Colors.red),
        title: const Text("Sign Out", style: TextStyle(color: Colors.red)),
      ),
    );
  }
}

Widget _card({required Widget child}) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: const [
        BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
      ],
    ),
    child: child,
  );
}
