import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class ThemeStete extends Equatable {
  final ThemeMode themeMode;
  const ThemeStete({this.themeMode = ThemeMode.system});
  ThemeStete copyWith ({ThemeMode? themeMode}){
    return ThemeStete(
      themeMode: themeMode?? this.themeMode
    );
  }
  
  @override
  List<Object?> get props => [themeMode];

}