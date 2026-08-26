import 'package:flutter_liveness_detection_randomized_plugin/index.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('LivenessDetectionConfig customization', () {
    test('keeps responsive label height and thresholds optional', () {
      final config = LivenessDetectionConfig();

      expect(config.stepLabelHeight, isNull);
      expect(config.thresholds, isNull);
    });

    test('stores custom label height and detection thresholds', () {
      final thresholds = <LivenessDetectionThreshold>[
        LivenessThresholdBlink(
          leftEyeProbability: 0.35,
          rightEyeProbability: 0.4,
        ),
        LivenessThresholdHead(rotationAngle: 15),
        LivenessThresholdSmile(probability: 0.5),
      ];

      final config = LivenessDetectionConfig(
        stepLabelHeight: 80,
        thresholds: thresholds,
      );

      expect(config.stepLabelHeight, 80);
      expect(config.thresholds, same(thresholds));
    });

    test('rejects a non-positive custom label height', () {
      expect(
        () => LivenessDetectionConfig(stepLabelHeight: 0),
        throwsAssertionError,
      );
    });
  });
}
