import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_constants.dart';

abstract class LocalDataSource {
  Future<bool> setOnboardingCompleted(bool value);
  bool getOnboardingCompleted();

  Future<bool> setMicPermissionAsked(bool value);
  bool getMicPermissionAsked();

  Future<bool> setThemeMode(String mode);
  String getThemeMode();
}

@LazySingleton(as: LocalDataSource)
class LocalDataSourceImpl implements LocalDataSource {
  final SharedPreferences sharedPreferences;

  LocalDataSourceImpl(this.sharedPreferences);

  @override
  bool getOnboardingCompleted() {
    return sharedPreferences.getBool(AppConstants.keyOnboardingCompleted) ?? false;
  }

  @override
  Future<bool> setOnboardingCompleted(bool value) {
    return sharedPreferences.setBool(AppConstants.keyOnboardingCompleted, value);
  }

  @override
  bool getMicPermissionAsked() {
    return sharedPreferences.getBool(AppConstants.keyMicPermissionAsked) ?? false;
  }

  @override
  Future<bool> setMicPermissionAsked(bool value) {
    return sharedPreferences.setBool(AppConstants.keyMicPermissionAsked, value);
  }

  @override
  String getThemeMode() {
    return sharedPreferences.getString(AppConstants.keyThemeMode) ?? 'dark';
  }

  @override
  Future<bool> setThemeMode(String mode) {
    return sharedPreferences.setString(AppConstants.keyThemeMode, mode);
  }
}
