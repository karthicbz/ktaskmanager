import 'dart:async';
import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'processes_state.dart';

class ProcessesCubit extends Cubit<ProcessesState> {
  Timer? processTimer;
  ProcessesCubit() : super(ProcessesLoading()) {
    processTimer = Timer.periodic(Duration(seconds: 1), (_) {
      _getInitialProcesses();
    });
  }

  Future<void> _getInitialProcesses() async {
    List<String> processes = [];
    var result = await Process.run("ps", [
      "-eo",
      "pid,%cpu,%mem,time,comm",
      "--sort=-%cpu",
    ]);
    processes.addAll(result.stdout.toString().split("\n"));
    // print(processes[0].split(" ").where((p) => p != "").toList());
    emit(
      ProcessesInitial(
        processes: [
          processes[0],
          ...processes.sublist(1, processes.length - 1),
        ],
      ),
    );
  }

  Future<void> stopProcess(String pid) async {
    await Process.run("kill", [pid]);
  }

  @override
  Future<void> close() {
    processTimer?.cancel();

    return super.close();
  }
}
