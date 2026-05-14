import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../controllers/uploade_controller.dart';
import '../models/upload_image_model.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final UploadController controller = Get.put(UploadController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Multi Upload')),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: controller.pickImages,
                child: const Text('Pick Images'),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: controller.uploadImages,
                child: const Text('Upload Images'),
              ),
            ),

            const SizedBox(height: 20),
            Expanded(
              child: Obx(() {
                if (controller.images.isEmpty) {
                  return const Center(child: Text('No Images Selected'));
                }

                return GridView.builder(
                  itemCount: controller.images.length,

                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,

                    crossAxisSpacing: 12,

                    mainAxisSpacing: 12,
                  ),

                  itemBuilder: (context, index) {
                    final item = controller.images[index];

                    return ClipRRect(
                      borderRadius: BorderRadius.circular(14),

                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.file(File(item.file.path), fit: BoxFit.cover),
                          if (item.status == UploadStatus.uploading)
                            Container(
                              color: Colors.black54,

                              child: Center(
                                child: CircularPercentIndicator(
                                  radius: 35,

                                  lineWidth: 6,

                                  percent: item.progress,

                                  animation: true,

                                  animateFromLastPercent: true,

                                  circularStrokeCap: CircularStrokeCap.round,

                                  progressColor: Colors.white,

                                  backgroundColor: Colors.white24,

                                  center: Text(
                                    '${(item.progress * 100).toStringAsFixed(0)}%',

                                    style: const TextStyle(
                                      color: Colors.white,

                                      fontWeight: FontWeight.bold,

                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          if (item.status == UploadStatus.success)
                            const Positioned(
                              top: 6,

                              right: 6,

                              child: CircleAvatar(
                                radius: 13,

                                backgroundColor: Colors.green,

                                child: Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ),
                            ),
                          if (item.status == UploadStatus.failed)
                            Container(
                              color: Colors.black54,

                              child: const Center(
                                child: Icon(
                                  Icons.close,
                                  color: Colors.red,
                                  size: 50,
                                ),
                              ),
                            ),
                          Positioned(
                            top: 6,

                            left: 6,

                            child: GestureDetector(
                              onTap: () {
                                controller.removeImage(index);
                              },

                              child: const CircleAvatar(
                                radius: 13,

                                backgroundColor: Colors.black87,

                                child: Icon(
                                  Icons.close,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
