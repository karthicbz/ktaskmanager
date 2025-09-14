import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ktaskmanager/bl/cubit/processes_cubit.dart';
import 'package:yaru/yaru.dart';

class ProcessesPage extends StatelessWidget {
  const ProcessesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProcessesCubit, ProcessesState>(
      builder: (context, state) {
        return (state is ProcessesLoading)
            ? YaruLinearProgressIndicator()
            : ListView(
                shrinkWrap: true,
                children: state.processes!
                    .map(
                      (process) => YaruMasterTile(
                        title: GestureDetector(
                          onTap: () {
                            String processId = process
                                .split(" ")
                                .where((p) => p != "")
                                .toList()[0];

                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: Text("Stop Process?"),
                                content: Text(
                                  "Do you want to stop this process $processId ?",
                                ),
                                actions: [
                                  OutlinedButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: Text("Cancel"),
                                  ),
                                  OutlinedButton(
                                    onPressed: () {
                                      context
                                          .read<ProcessesCubit>()
                                          .stopProcess(processId);
                                      Navigator.pop(context);
                                    },
                                    child: Text("Stop"),
                                  ),
                                ],
                              ),
                            );
                          },
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: process
                                .split(" ")
                                .where((p) => p != "")
                                .map(
                                  (p) => SizedBox(width: 100, child: Text(p)),
                                )
                                .toList(),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              );
      },
    );
  }
}
