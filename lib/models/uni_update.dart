class UniUpdate {
  final String id;
  final String title;
  final String body;
  final String time;
  final String tag;
  final String? imageUrl; // optional card image
  final bool isTextOnly;

  const UniUpdate({
    required this.id,
    required this.title,
    required this.body,
    required this.time,
    required this.tag,
    this.imageUrl,
    this.isTextOnly = false,
  });
}
