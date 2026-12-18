import 'package:flutter_application_1/features/home/cubit/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(HomeInit(todos: []));

  void addTodo(String todoTitle) {
    List<String> updatedTodos = List.from(state.todos);
    updatedTodos.add(todoTitle);
    emit(HomeAdded(todos: updatedTodos));
  }

  void deleteTodo(int index) {
    List<String> updatedTodos = List.from(state.todos);
    updatedTodos.removeAt(index);
    emit(HomeDeleted(todos: updatedTodos));
  }
}
