import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:local_auth_android/local_auth_android.dart';
import '../models/pms_task_models.dart';

/// Abstract interface for Biometric Verification Providers.
/// Allows swapping between Native Android OS Biometrics and External Office USB Fingerprint Scanners.
abstract class BiometricProvider {
  Future<bool> isSupported();
  Future<bool> canAuthenticate();
  Future<List<String>> getAvailableBiometrics();
  Future<BiometricAuthOutcome> authenticate({
    required String reason,
    String title = 'Fingerprint / Biometric Verification',
    String subtitle = 'Verify your identity for ScholarshipHive PMS',
    String cancelButton = 'Cancel',
  });
}

/// Official Native Android OS Biometric Implementation using Flutter's local_auth.
/// Interacts with Android's native BiometricPrompt API through FlutterFragmentActivity.
class AndroidNativeBiometricProvider implements BiometricProvider {
  final LocalAuthentication _auth = LocalAuthentication();

  @override
  Future<bool> isSupported() async {
    if (kIsWeb) return false;
    try {
      return await _auth.isDeviceSupported();
    } on PlatformException catch (e) {
      debugPrint('[BiometricService] isDeviceSupported error: $e');
      return false;
    } catch (e) {
      debugPrint('[BiometricService] isDeviceSupported unsupported: $e');
      return false;
    }
  }

  @override
  Future<bool> canAuthenticate() async {
    if (kIsWeb) return false;
    try {
      final isSupported = await _auth.isDeviceSupported();
      final canCheck = await _auth.canCheckBiometrics;
      return isSupported && canCheck;
    } on PlatformException catch (e) {
      debugPrint('[BiometricService] canAuthenticate error: $e');
      return false;
    } catch (e) {
      debugPrint('[BiometricService] canAuthenticate unsupported: $e');
      return false;
    }
  }

  @override
  Future<List<String>> getAvailableBiometrics() async {
    if (kIsWeb) return [];
    try {
      final types = await _auth.getAvailableBiometrics();
      return types.map((t) => t.name).toList();
    } on PlatformException catch (e) {
      debugPrint('[BiometricService] getAvailableBiometrics error: $e');
      return [];
    } catch (e) {
      debugPrint('[BiometricService] getAvailableBiometrics unsupported: $e');
      return [];
    }
  }

  @override
  Future<BiometricAuthOutcome> authenticate({
    required String reason,
    String title = 'Fingerprint / Biometric Verification',
    String subtitle = 'Verify your identity for ScholarshipHive PMS',
    String cancelButton = 'Cancel',
  }) async {
    try {
      final canAuth = await canAuthenticate();
      if (!canAuth) {
        return const BiometricAuthOutcome(
          isSuccess: false,
          method: 'android_native_biometric',
          message: 'Biometric hardware is not available or no biometrics are enrolled on this device.',
          errorCode: 'NOT_AVAILABLE',
        );
      }

      final authenticated = await _auth.authenticate(
        localizedReason: reason,
        authMessages: <AuthMessages>[
          AndroidAuthMessages(
            signInTitle: title,
            biometricHint: subtitle,
            cancelButton: cancelButton,
            biometricNotRecognized: 'Fingerprint not recognized. Try again.',
            biometricSuccess: 'Fingerprint verified successfully.',
            goToSettingsButton: 'Open Settings',
            goToSettingsDescription: 'Please enroll fingerprint biometrics in your Android settings.',
          ),
        ],
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
          sensitiveTransaction: true,
          useErrorDialogs: true,
        ),
      );

      return BiometricAuthOutcome(
        isSuccess: authenticated,
        method: 'android_native_biometric',
        message: authenticated ? 'Verified successfully' : 'Authentication failed or dismissed',
      );
    } on PlatformException catch (e) {
      debugPrint('[BiometricService] authenticate PlatformException: ${e.code} - ${e.message}');
      String userFriendlyMessage = 'Biometric verification failed.';
      if (e.code == 'NotAvailable') {
        userFriendlyMessage = 'Biometric hardware is not available on this device.';
      } else if (e.code == 'NotEnrolled') {
        userFriendlyMessage = 'No fingerprints are enrolled on this device. Please enroll a fingerprint in Android Settings.';
      } else if (e.code == 'LockedOut' || e.code == 'PermanentlyLockedOut') {
        userFriendlyMessage = 'Too many failed attempts. Biometric sensor is temporarily locked out.';
      } else if (e.code == 'PasscodeNotSet') {
        userFriendlyMessage = 'Please set up a screen lock or PIN before using biometric verification.';
      }
      return BiometricAuthOutcome(
        isSuccess: false,
        method: 'android_native_biometric',
        message: userFriendlyMessage,
        errorCode: e.code,
      );
    } catch (e) {
      return BiometricAuthOutcome(
        isSuccess: false,
        method: 'android_native_biometric',
        message: 'Unexpected biometric verification error: $e',
        errorCode: 'UNKNOWN',
      );
    }
  }
}

/// External Office USB Fingerprint Scanner Provider Specification.
/// Prepared for hardware such as SecuGen Hamster Pro 20, Mantra MFS100, or DigitalPersona U.are.U 4500.
/// Requires official manufacturer USB OTG Android SDK / native service binding.
class ExternalUsbScannerProvider implements BiometricProvider {
  final String modelName;

  ExternalUsbScannerProvider({this.modelName = 'SecuGen Hamster Pro 20 / Mantra MFS100'});

  @override
  Future<bool> isSupported() async {
    // External USB scanner support requires Android USB host permissions and hardware connection
    return isAndroidDevice();
  }

  @visibleForTesting
  static bool isAndroidDevice({
    bool? isWebOverride,
    TargetPlatform? platformOverride,
  }) {
    final onWeb = isWebOverride ?? kIsWeb;
    final platform = platformOverride ?? defaultTargetPlatform;
    return !onWeb && platform == TargetPlatform.android;
  }

  @override
  Future<bool> canAuthenticate() async {
    // Verified when scanner is physically attached via USB OTG and authorized by Android USB Manager
    return false;
  }

  @override
  Future<List<String>> getAvailableBiometrics() async {
    return ['external_optical_fingerprint'];
  }

  @override
  Future<BiometricAuthOutcome> authenticate({
    required String reason,
    String title = 'External USB Scanner Verification',
    String subtitle = 'Place finger on office USB optical scanner',
    String cancelButton = 'Cancel',
  }) async {
    return BiometricAuthOutcome(
      isSuccess: false,
      method: 'external_usb_scanner',
      message: 'External scanner ($modelName) requires physical USB OTG connection and manufacturer native driver.',
      errorCode: 'HARDWARE_NOT_CONNECTED',
    );
  }
}

/// Singleton Biometric Service for ScholarshipHive Mobile App.
class PmsBiometricService {
  static final PmsBiometricService _instance = PmsBiometricService._internal();
  factory PmsBiometricService() => _instance;
  static PmsBiometricService get instance => _instance;

  PmsBiometricService._internal();

  final BiometricProvider _nativeProvider = AndroidNativeBiometricProvider();
  final BiometricProvider _externalProvider = ExternalUsbScannerProvider();

  BiometricProvider get activeProvider => _nativeProvider;
  BiometricProvider get externalProvider => _externalProvider;

  /// Check whether the device can authenticate biometrics.
  Future<bool> canAuthenticate() => _nativeProvider.canAuthenticate();

  /// Check whether hardware is supported.
  Future<bool> isSupported() => _nativeProvider.isSupported();

  /// List available biometric types.
  Future<List<String>> getAvailableBiometrics() => _nativeProvider.getAvailableBiometrics();

  /// Perform native fingerprint authentication for a task.
  Future<BiometricAuthOutcome> authenticateForTask({
    required String taskTitle,
    String prompt = 'Please authenticate your fingerprint to verify completion of this task.',
  }) {
    return _nativeProvider.authenticate(
      reason: prompt,
      title: 'Biometric Verification',
      subtitle: taskTitle,
    );
  }
}
