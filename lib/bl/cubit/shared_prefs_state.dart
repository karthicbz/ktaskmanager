part of 'shared_prefs_cubit.dart';

@immutable
sealed class SharedPrefsState {
  final SharedPreferences? prefs;

  const SharedPrefsState({this.prefs});
}

final class SharedPrefs extends SharedPrefsState {
  const SharedPrefs({super.prefs});
}
