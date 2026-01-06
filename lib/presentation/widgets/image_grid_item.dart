import 'package:flutter/material.dart';
import '../../data/models/drive_file.dart';

class ImageGridItem extends StatelessWidget {
  final DriveFile file;
  final VoidCallback onDelete;

  const ImageGridItem({
    super.key,
    required this.file,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          Expanded(
            child: file.thumbnailLink != null
                ? Image.network(file.thumbnailLink!, fit: BoxFit.cover)
                : const Icon(Icons.image, size: 50),
          ),
          Padding(
            padding: const EdgeInsets.all(4),
            child: Text(
              file.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete, size: 20),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}
