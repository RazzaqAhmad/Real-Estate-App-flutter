import 'package:flutter/material.dart';
import 'package:real_estate_app/features/profile/data/models/notification_model.dart';
import 'package:real_estate_app/features/profile/presentation/widgets/notificationcard.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  int selectedTab = 0;

  final List<String> tabs = ["All", "Unread", "Tours", "Messages"];

  final List<AppNotification> notifications = [
    AppNotification(
      id: "1",
      title: "Tour Reminder",
      message: "Your tour at Modern Loft Downtown is in 30 minutes",
      time: "Just now",
      type: 0,
      isRead: false,
    ),
    AppNotification(
      id: "2",
      title: "New Match Found",
      message: "We found a property that matches your preferences",
      time: "2 hours ago",
      type: 1,
      isRead: false,
    ),
    AppNotification(
      id: "3",
      title: "New Message",
      message: "Sarah Johnson replied to your inquiry",
      time: "5 hours ago",
      type: 2,
      isRead: true,
    ),
    AppNotification(
      id: "4",
      title: "Price Drop Alert",
      message: "Luxury Penthouse Suite reduced by \$500",
      time: "1 day ago",
      type: 3,
      isRead: true,
    ),
  ];

  List<AppNotification> get filtered {
    switch (selectedTab) {
      case 1:
        return notifications.where((n) => !n.isRead).toList();
      case 2:
        return notifications.where((n) => n.type == 0).toList();
      case 3:
        return notifications.where((n) => n.type == 2).toList();
      default:
        return notifications;
    }
  }

  int get unreadCount => notifications.where((n) => !n.isRead).length;

  void markAllRead() {
    setState(() {
      for (var n in notifications) {
        n.isRead = true;
      }
    });
  }

  void deleteNotification(String id) {
    setState(() {
      notifications.removeWhere((n) => n?.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Notifications ($unreadCount)",
          style: const TextStyle(color: Colors.black),
        ),
        actions: [
          TextButton(
            onPressed: markAllRead,
            child: const Text("Mark All Read"),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildTabs(),
          Expanded(
            child: filtered.isEmpty
                ? const Center(child: Text("No notifications"))
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 20),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final n = filtered[index];

                      return Dismissible(
                        key: ValueKey(n.id),
                        direction: DismissDirection.endToStart,
                        onDismissed: (_) => deleteNotification(n.id),
                        background: Container(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 6,
                          ),
                          padding: const EdgeInsets.only(right: 20),
                          alignment: Alignment.centerRight,
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        child: NotificationCard(
                          notification: n,
                          onTap: () {
                            setState(() => n.isRead = true);
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          final selected = selectedTab == index;

          return GestureDetector(
            onTap: () => setState(() => selectedTab = index),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: selected ? const Color(0xff2D68FF) : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xffE5E7EB)),
              ),
              alignment: Alignment.center,
              child: Text(
                tabs[index],
                style: TextStyle(
                  color: selected ? Colors.white : Colors.black87,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        },
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemCount: tabs.length,
      ),
    );
  }
}
