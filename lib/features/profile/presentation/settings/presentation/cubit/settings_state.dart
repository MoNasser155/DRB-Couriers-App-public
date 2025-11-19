part of 'settings_cubit.dart';

abstract class SettingsState {}

class SettingsInitial extends SettingsState {}

class SettingsLoading extends SettingsState {}

class SettingsDeletingAccount extends SettingsState {}

class SettingsAccountDeleted extends SettingsState {
  final String message;

  SettingsAccountDeleted({required this.message});
}

class SettingsError extends SettingsState {
  final String message;

  SettingsError({required this.message});
}
