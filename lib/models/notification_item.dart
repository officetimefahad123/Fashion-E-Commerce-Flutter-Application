class StoreNotification {
  const StoreNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.timeAgo,
    required this.isRead,
  });

  final String id;
  final String title;
  final String body;
  final String timeAgo;
  final bool isRead;

  StoreNotification copyWith({bool? isRead}) {
    return StoreNotification(
      id: id,
      title: title,
      body: body,
      timeAgo: timeAgo,
      isRead: isRead ?? this.isRead,
    );
  }
}
