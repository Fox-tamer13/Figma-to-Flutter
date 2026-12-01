import 'package:flutter/material.dart';
import '../models/photo.dart';
import '../view_models/photos_view_model.dart';

class PhotoViewerScreen extends StatelessWidget {
  const PhotoViewerScreen({
    super.key,
    required this.photo,
    required this.photosViewModel,
  });

  final Photo photo;
  final PhotosViewModel photosViewModel;

  Future<void> _confirmDelete(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete this photo?'),
        content: const Text ("It will be put to the grave forevermore."),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          )
        ],
      ),
    );
    if (confirmed != true) {
      return;
    }

    final bool deleted = await photosViewModel.deletePhoto(photo);
    if (deleted) {
      navigator.pop();
    }
    messenger.showSnackBar(
      SnackBar(content: Text(deleted ? 'Photo deleted' : "Couldn't delete the photo")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.close),
          tooltip: 'Close,'
        ),
        actions: [
          IconButton(
            onPressed: () => _confirmDelete(context),
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Delete photo',
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: InteractiveViewer(
            child: Image.memory(
              photo.bytes,
              fit: BoxFit.contain,
              semanticLabel: photo.description,
            ),
          ),
        ),
      ),
    );
  }
}