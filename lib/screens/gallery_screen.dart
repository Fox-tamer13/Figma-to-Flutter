import 'package:flutter/material.dart';
import '../models/photo.dart';
import '../view_models/photos_view_model.dart';
import '../widgets/widgets.dart';
import 'photo_viewer_screen.dart';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key, required this.photosViewModel});

  final PhotosViewModel photosViewModel;

  void _openPhoto(BuildContext context, Photo photo) {
  Navigator.of(context).push(
    MaterialPageRoute(
      fullscreenDialog: true,
      builder: (context) => PhotoViewerScreen(
        photo: photo,
        photosViewModel: photosViewModel,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: const AppHeader(title: 'The Spoopy Spoops'),
      body: ListenableBuilder(
        listenable: photosViewModel,
        builder: (context, child) {
          final List<Photo> photos = photosViewModel.photos;

          if (photosViewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (photosViewModel.errorMessage != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text(
                  photosViewModel.errorMessage!,
                  style: textTheme.bodyLarge?.copyWith(color: colorScheme.error),
                  textAlign: TextAlign.center
                ),
              ),
            );
          }
          if (photos.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child:  Text(
                  'No photos yet. Use the camera button to take one!',
                  style: textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }
          return GridView.builder(
            padding: const EdgeInsets.all(12.0),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 150,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8, 
            ),
            itemCount: photos.length,
            itemBuilder: (context, index) {
              final Photo photo = photos[index];
              return GestureDetector(
                onTap: () => _openPhoto(context, photo),
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.memory(
                      photo.bytes,
                      fit: BoxFit.cover,
                      cacheWidth: 300,
                      semanticLabel: photo.description,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
