import 'dart:io';

import 'package:flutter/material.dart';
import 'package:yaru/widgets.dart';

class PerformancePage extends StatelessWidget {
  const PerformancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // OutlinedButton(
        //   onPressed: () async {
        //     var result = await Process.run("ps", ["aux"]);
        //     print(result.stdout.toString().split("\n"));
        //   },
        //   child: Text("Get process info"),
        // ),
        YaruTile(
          title: Text(
            "USER         PID %CPU %MEM    VSZ   RSS TTY      STAT START   TIME COMMAND",
          ),
          style: YaruTileStyle.banner,
        ),
        YaruTile(
          title: Text(
            "root           1  0.0  0.0  22660 13828 ?        Ss   17:53   0:01 /sbin/init splash",
          ),
        ),
      ],
    );
  }
}
