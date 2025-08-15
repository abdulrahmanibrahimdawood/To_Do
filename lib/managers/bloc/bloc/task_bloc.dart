import 'package:equatable/equatable.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:to_do/models/task_model.dart';
import 'package:uuid/uuid.dart';

part 'task_event.dart';
part 'task_state.dart';

class TaskBloc extends HydratedBloc<TaskEvent, TaskState> {
  TaskBloc() : super(TaskInitial()) {
    on<AddTaskEvent>((event, emit) {
      final model = TaskModel(
        id: Uuid().v4(),
        title: event.title,
        isCompleted: false,
      );
      emit(UpdateTask([...state.tasksList, model]));
    });
    on<RemoveTaskEvent>((event, emit) {
      final List<TaskModel> newList = state.tasksList
          .where((task) => task.id != event.id)
          .toList();
      emit(UpdateTask(newList));
    });
    on<ToggleTaskEvent>((event, emit) {
      final List<TaskModel> newList = state.tasksList.map((task) {
        return task.id == event.id
            ? task.copyWith(isCompleted: !task.isCompleted)
            : task;
      }).toList();
      emit(UpdateTask(newList));
    });
  }

  @override
  TaskState? fromJson(Map<String, dynamic> json) {
    return UpdateTask(
      (json['todoList'] as List<dynamic>)
          .map((e) => TaskModel.fromJson(e))
          .toList(),
    );
  }

  @override
  Map<String, dynamic>? toJson(TaskState state) {
    return {"todoList": state.tasksList.map((todo) => todo.toJson()).toList()};
  }
}
