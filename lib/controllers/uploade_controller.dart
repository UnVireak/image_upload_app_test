import 'dart:io';

import 'package:dio/dio.dart';
import 'package:get/get.dart' hide FormData, MultipartFile;
import 'package:image_picker/image_picker.dart';

import '../models/upload_image_model.dart';
import '../services/api_service.dart';

class UploadController extends GetxController {

  final Dio dio = Dio();

  RxList<UploadImageModel> images =
      <UploadImageModel>[].obs;

  Future<void> pickImages() async {

    final picker = ImagePicker();

    final pickedFiles =
    await picker.pickMultiImage();

    if (pickedFiles.isEmpty) return;

    images.addAll(

      pickedFiles.map(
            (e) => UploadImageModel(
          file: File(e.path),
        ),
      ),
    );
  }

  Future<void> uploadImages() async {

    for (final image in images) {

      if (image.status ==
          UploadStatus.success) {
        continue;
      }

      try {

        image.status =
            UploadStatus.uploading;

        images.refresh();

        String fileName =
            image.file.path
                .split('/')
                .last;

        FormData formData =
        FormData.fromMap({

          'image':
          await MultipartFile.fromFile(
            image.file.path,
            filename: fileName,
          ),
        });

        final response = await dio.post(

          '${ApiService.baseUrl}/upload',

          data: formData,

          onSendProgress: (
              sent,
              total,
              ) {

            image.progress =
                sent / total;

            images.refresh();
          },
        );

        final imageId =
        response.data['imageId'];

        image.imageUrl =
        '${ApiService.baseUrl}/image/$imageId';

        image.status =
            UploadStatus.success;

      } catch (e) {

        image.status =
            UploadStatus.failed;

        image.error = e.toString();

      }

      images.refresh();
    }
  }

  void removeImage(int index) {
    images.removeAt(index);
  }
}