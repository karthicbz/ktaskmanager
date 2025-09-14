part of 'processes_cubit.dart';

@immutable
sealed class ProcessesState {
  final List<String>? processes;

  const ProcessesState({required this.processes});
}

final class ProcessesInitial extends ProcessesState {
  const ProcessesInitial({super.processes});
}

final class ProcessesLoading extends ProcessesState {
  const ProcessesLoading({super.processes});
}
