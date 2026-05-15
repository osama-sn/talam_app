import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:talam_app/core/theme/controller/theme_stete.dart';

class ThemeCubit extends Cubit<ThemeStete> {
 final SharedPreferences _preferences;
 static const String _themeKey = "app_theme_mode";
 ThemeCubit(this._preferences) :super(const ThemeStete()){
  _loadTheme();
 }
 void _loadTheme(){
  final savedTheme = _preferences.getString(_themeKey);
  if (savedTheme != null) {
    final mode = ThemeMode.values.firstWhere(
      (e) => e.name == savedTheme,
      orElse: () => ThemeMode.system,
    );
    emit(state.copyWith(themeMode: mode));
  }
 }

 Future<void> toggleTheme()async{
  final newMode = state.themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
  emit(state.copyWith(themeMode: newMode));
  await setTheme(newMode);
 }
 Future <void> setTheme (ThemeMode mode)async{
  emit(state.copyWith(themeMode: mode));
  await _preferences.setString(_themeKey, mode.name);
 }


}