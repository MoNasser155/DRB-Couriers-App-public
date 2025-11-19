import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../constants/app_constants.dart';
import '../helpers/helper_methods/shared_pref_helper.dart';

part 'global_theming_state.dart';

class GlobalThemingCubit extends Cubit<GlobalThemingState> {
  GlobalThemingCubit() : super(GlobalThemingState.initial()) {
    _loadTheme();
  }

  static GlobalThemingCubit get(context) => BlocProvider.of(context);

  Future<void> _loadTheme() async {
    final savedTheme = await SharedPrefHelper.getString(AppConstants.themeKey);
    if (savedTheme.isNotEmpty) {
      final themeMode = ThemeMode.values.firstWhere(
        (mode) => mode.toString() == savedTheme,
        orElse: () => ThemeMode.system,
      );
      emit(GlobalThemingState(themeMode: themeMode));
    }
  }

  Future<void> toggleTheme() async {
    final newThemeMode =
        state.themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    await _saveTheme(newThemeMode);
    emit(GlobalThemingState(themeMode: newThemeMode));
  }

  Future<void> setThemeMode(ThemeMode themeMode) async {
    await _saveTheme(themeMode);
    emit(GlobalThemingState(themeMode: themeMode));
  }

  Future<void> _saveTheme(ThemeMode themeMode) async {
    await SharedPrefHelper.setData(AppConstants.themeKey, themeMode.toString());
  }

  bool get isDarkMode => state.themeMode == ThemeMode.dark;

  bool get isLightMode => state.themeMode == ThemeMode.light;

  bool get isSystemMode => state.themeMode == ThemeMode.system;
}
