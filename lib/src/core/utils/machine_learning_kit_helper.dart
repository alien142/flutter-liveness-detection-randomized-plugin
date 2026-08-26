import 'package:flutter_liveness_detection_randomized_plugin/index.dart';

class MachineLearningKitHelper {
  MachineLearningKitHelper._privateConstructor();
  static final MachineLearningKitHelper instance =
      MachineLearningKitHelper._privateConstructor();

  final FaceDetector faceDetector = FaceDetector(
    options: FaceDetectorOptions(
      enableContours: Platform.isIOS,
      enableClassification: true,
      enableLandmarks: Platform.isIOS,
      enableTracking: Platform.isIOS,
      performanceMode: Platform.isAndroid
          ? FaceDetectorMode.fast
          : FaceDetectorMode.accurate,
    ),
  );

  Future<List<Face>> processInputImage(InputImage imgFile) async {
    final maxAttempts = Platform.isAndroid ? 1 : 3;

    for (var attempt = 0; attempt < maxAttempts; attempt++) {
      try {
        final faces = await faceDetector.processImage(imgFile);
        if (faces.isNotEmpty || Platform.isAndroid) return faces;
      } catch (e) {
        debugPrint('Face detection error (attempt ${attempt + 1}): $e');
        return [];
      }
    }

    return [];
  }
}
