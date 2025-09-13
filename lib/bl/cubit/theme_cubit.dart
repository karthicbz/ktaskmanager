import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:ktaskmanager/bl/cubit/shared_prefs_cubit.dart';
import 'package:meta/meta.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  final SharedPrefsCubit sharedPrefsCubit;
  late final StreamSubscription _themeStreamSubscription;
  ThemeCubit({required this.sharedPrefsCubit}) : super(Theme()) {
    _themeStreamSubscription = sharedPrefsCubit.stream.listen((spState) {
      final themeValue = spState.prefs?.getBool("isDarkMode");
      if (themeValue != null) {
        emit(Theme(isDarkTheme: themeValue));
      }
    });
  }

  void toggleDarkMode(bool value) {
    sharedPrefsCubit.state.prefs?.setBool("isDarkMode", value);
    emit(Theme(isDarkTheme: value));
  }

  @override
  Future<void> close() {
    _themeStreamSubscription.cancel();
    return super.close();
  }
}
