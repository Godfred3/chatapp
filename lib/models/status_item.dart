class StatusItem {
  final String name;
  final String time;
  final String avatar;
   final String? avatarUrl;
  final bool isViewed;

  const StatusItem({
    required this.name,
    required this.time,
    required this.avatar,
    this.avatarUrl,
    required this.isViewed,
  });
}