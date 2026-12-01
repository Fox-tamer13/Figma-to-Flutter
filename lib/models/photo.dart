import 'dart:typed_data';

class Photo {
  final DateTime takenAt;
  final Uint8List bytes;

  const Photo({
    required this.takenAt,
    required this.bytes,
  });

  String get description {
    final int hour = takenAt.hour % 12 == 0 ? 12 : takenAt.hour % 12;
    final String minute = takenAt.minute.toString().padLeft(2, '0');
    final String amPm = takenAt.hour < 12 ? 'AM' : 'PM';
    return 'Photo taken ${takenAt.month}/${takenAt.day}/${takenAt.year} $hour:$minute $amPm';
  }

  @override
  String toString() => 'Photo taken $takenAt (${bytes.length} bytes)';
}