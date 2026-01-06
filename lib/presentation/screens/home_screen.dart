import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../providers/drive_provider.dart';
import '../widgets/image_grid_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Google Drive Images'),
        actions: [
          Consumer<DriveProvider>(
            builder: (context, provider, _) {
              if (provider.isSignedIn) {
                return IconButton(
                  icon: const Icon(Icons.logout),
                  onPressed: () => provider.signOut(),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: Consumer<DriveProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!provider.isSignedIn) {
            return Center(
              child: ElevatedButton(
                onPressed: () => provider.signIn(),
                child: const Text('Sign in with Google'),
              ),
            );
          }

          if (provider.images.isEmpty) {
            return const Center(child: Text('No images found'));
          }

          return GridView.builder(
            padding: const EdgeInsets.all(8),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: provider.images.length,
            itemBuilder: (context, index) {
              final image = provider.images[index];
              return ImageGridItem(
                file: image,
                onDelete: () => _deleteImage(context, provider, image.id),
              );
            },
          );
        },
      ),
      floatingActionButton: Consumer<DriveProvider>(
        builder: (context, provider, _) {
          if (provider.isSignedIn) {
            return FloatingActionButton(
              onPressed: () => _uploadImage(context, provider),
              child: const Icon(Icons.add_photo_alternate),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Future<void> _uploadImage(BuildContext context, DriveProvider provider) async {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image == null) return;

    final file = File(image.path);
    final success = await provider.uploadImage(file, image.name);

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success ? 'Image uploaded successfully' : 'Upload failed'),
        ),
      );
    }
  }

  Future<void> _deleteImage(BuildContext context, DriveProvider provider, String fileId) async {
    final success = await provider.deleteImage(fileId);

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(success ? 'Image deleted' : 'Delete failed')),
      );
    }
  }
}
