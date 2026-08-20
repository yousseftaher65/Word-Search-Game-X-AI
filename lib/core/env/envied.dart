import 'package:envied/envied.dart';

part 'envied.g.dart';

@Envied(path: 'lib/core/env/.env')
abstract class EnviedConfig {
  @EnviedField(varName: 'FIREBASE_API_KEY_ANDROID')
  static const String firebaseApiKeyAndroid = _EnviedConfig.firebaseApiKeyAndroid;

  @EnviedField(varName: 'FIREBASE_APP_ID_ANDROID')
  static const String firebaseAppIdAndroid = _EnviedConfig.firebaseAppIdAndroid;

  @EnviedField(varName: 'FIREBASE_MESSAGING_SENDER_ID')
  static const String firebaseMessagingSenderId = _EnviedConfig.firebaseMessagingSenderId;

  @EnviedField(varName: 'FIREBASE_PROJECT_ID')
  static const String firebaseProjectId = _EnviedConfig.firebaseProjectId;

  @EnviedField(varName: 'FIREBASE_STORAGE_BUCKET')
  static const String firebaseStorageBucket = _EnviedConfig.firebaseStorageBucket;

  @EnviedField(varName: 'FIREBASE_API_KEY_IOS')
  static const String firebaseApiKeyIos = _EnviedConfig.firebaseApiKeyIos;

  @EnviedField(varName: 'FIREBASE_APP_ID_IOS')
  static const String firebaseAppIdIos = _EnviedConfig.firebaseAppIdIos;

  @EnviedField(varName: 'FIREBASE_IOS_BUNDLE_ID')
  static const String firebaseIosBundleId = _EnviedConfig.firebaseIosBundleId;
}
