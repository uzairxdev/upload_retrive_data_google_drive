class DriveFile {
  final String id;
  final String name;
  final String? thumbnailLink;
  final DateTime? createdTime;

  DriveFile({
    required this.id,
    required this.name,
    this.thumbnailLink,
    this.createdTime,
  });
}
