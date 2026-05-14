import 'dart:io';

enum UploadStatus {
  pending,
  uploading,
  success,
  failed,
}

class UploadImageModel {

  File file;

  double progress;

  UploadStatus status;

  String? imageUrl;

  String? error;

  UploadImageModel({
    required this.file,
    this.progress = 0,
    this.status = UploadStatus.pending,
    this.imageUrl,
    this.error,
  });
}