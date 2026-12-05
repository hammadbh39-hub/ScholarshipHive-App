import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scholarship_hive/pms/services/biometric_service.dart';
import 'package:scholarship_hive/pms/services/notification_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Platform Safety & Cross-Platform Compatibility Tests', () {
    test('PmsNotificationService resolves platform safely across Web, Android, iOS, and Desktop', () {
      expect(
        PmsNotificationService.resolvePlatformName(
          isWebOverride: true,
          platformOverride: TargetPlatform.android,
        ),
        'web',
      );
      expect(
        PmsNotificationService.resolvePlatformName(
          isWebOverride: false,
          platformOverride: TargetPlatform.android,
        ),
        'android',
      );
      expect(
        PmsNotificationService.resolvePlatformName(
          isWebOverride: false,
          platformOverride: TargetPlatform.iOS,
        ),
        'ios',
      );
      expect(
        PmsNotificationService.resolvePlatformName(
          isWebOverride: false,
          platformOverride: TargetPlatform.windows,
        ),
        'web',
      );
    });

    test('ExternalUsbScannerProvider checks Android safely without dart:io Platform crashes', () async {
      expect(
        ExternalUsbScannerProvider.isAndroidDevice(
          isWebOverride: true,
          platformOverride: TargetPlatform.android,
        ),
        isFalse,
      );
      expect(
        ExternalUsbScannerProvider.isAndroidDevice(
          isWebOverride: false,
          platformOverride: TargetPlatform.android,
        ),
        isTrue,
      );
      expect(
        ExternalUsbScannerProvider.isAndroidDevice(
          isWebOverride: false,
          platformOverride: TargetPlatform.iOS,
        ),
        isFalse,
      );

      final provider = ExternalUsbScannerProvider();
      expect(await provider.canAuthenticate(), isFalse);
      final outcome = await provider.authenticate(reason: 'Verify identity');
      expect(outcome.isSuccess, isFalse);
      expect(outcome.errorCode, 'HARDWARE_NOT_CONNECTED');
    });

    test('AndroidNativeBiometricProvider handles unsupported host platform gracefully', () async {
      final provider = AndroidNativeBiometricProvider();
      expect(await provider.isSupported(), isFalse);
      expect(await provider.canAuthenticate(), isFalse);
      expect(await provider.getAvailableBiometrics(), isEmpty);
    });
  });
}
