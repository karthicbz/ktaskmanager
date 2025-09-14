import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ktaskmanager/bl/cubit/processes_cubit.dart';
import 'package:ktaskmanager/bl/cubit/shared_prefs_cubit.dart';
import 'package:ktaskmanager/bl/cubit/theme_cubit.dart';
import 'package:ktaskmanager/presentation/pages/homepage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (_) => SharedPrefsCubit()),

        RepositoryProvider(
          create: (_) => ThemeCubit(sharedPrefsCubit: SharedPrefsCubit()),
        ),

        RepositoryProvider(create: (_) => ProcessesCubit()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) {
          return MaterialApp(
            title: 'Flutter Demo',

            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.lightBlueAccent,
                brightness: (state.isDarkTheme ?? false)
                    ? Brightness.dark
                    : Brightness.light,
              ),
              useMaterial3: false,
            ),
            home: Homepage(),
          );
        },
      ),
    );
  }
}
