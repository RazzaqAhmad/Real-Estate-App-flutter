class AppNotification {
  final String id;
  final String title;
  final String message;
  final String time;
  final int type;
  bool isRead;

  AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    required this.type,
    this.isRead = false,
  });
}
