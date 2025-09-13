import 'package:flutter/material.dart';
import 'package:ktaskmanager/presentation/data/constants.dart';
import 'package:ktaskmanager/presentation/pages/performance_page.dart';
import 'package:ktaskmanager/presentation/pages/processes_page.dart';
import 'package:ktaskmanager/presentation/pages/settings_page.dart';
import 'package:ktaskmanager/presentation/pages/startup_apps.dart';
import 'package:yaru/yaru.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    List<Widget> screens = [
      ProcessesPage(),
      PerformancePage(),
      StartupApps(),
      SettingsPage(),
    ];
    return YaruMasterDetailPage(
      length: AppConstants.menuOptions.length,
      appBar: AppBar(title: const Text('Menu'), leading: Icon(YaruIcons.menu)),
      tileBuilder: (context, index, selected, someSelected) => YaruMasterTile(
        leading: Icon(AppConstants.menuOptions[index].keys.first),
        title: Text(AppConstants.menuOptions[index].values.first),
      ),
      pageBuilder: (context, index) => YaruDetailPage(
        appBar: AppBar(
          title: Text(AppConstants.menuOptions[index].values.first),
        ),
        body: screens[index],
      ),
    );
  }
}
