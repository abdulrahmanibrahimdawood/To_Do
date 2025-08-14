part of 'task_bloc.dart';

sealed class TaskEvent //extends Equatable
{
  // const TaskEvent();

  // @override
  // List<Object> get props => [];
}

final class AddTaskEvent extends TaskEvent {
  final String title;

  AddTaskEvent({required this.title});
}

final class RemoveTaskEvent extends TaskEvent {
  final String id;

  RemoveTaskEvent({required this.id});
}

final class ToggleTaskEvent extends TaskEvent {
  final String id;

  ToggleTaskEvent({required this.id});
}
