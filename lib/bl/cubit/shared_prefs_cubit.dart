import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'shared_prefs_state.dart';

class SharedPrefsCubit extends Cubit<SharedPrefsState> {
  SharedPrefsCubit() : super(SharedPrefs()) {
    _initPrefs();
  }

  Future<void> _initPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    emit(SharedPrefs(prefs: prefs));
  }
}
