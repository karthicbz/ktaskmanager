part of 'theme_cubit.dart';

@immutable
sealed class ThemeState {
  final bool? isDarkTheme;

  const ThemeState({this.isDarkTheme});
}

final class Theme extends ThemeState {
  const Theme({super.isDarkTheme});
}
