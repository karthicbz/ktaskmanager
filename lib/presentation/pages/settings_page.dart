import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ktaskmanager/bl/cubit/shared_prefs_cubit.dart';
import 'package:ktaskmanager/bl/cubit/theme_cubit.dart';
import 'package:yaru/yaru.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BlocBuilder<ThemeCubit, ThemeState>(
          builder: (context, state) {
            return YaruTile(
              title: Text("Dark mode"),
              trailing: YaruSwitch(
                value: state.isDarkTheme!,
                onChanged: (value) {
                  BlocProvider.of<ThemeCubit>(context).toggleDarkMode(value);
                },
              ),
            );
          },
        ),
      ],
    );
  }
}
