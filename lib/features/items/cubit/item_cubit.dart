import 'package:flutter_application_1/features/items/cubit/states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ItemsCubit extends Cubit<ItemsStates> {
  ItemsCubit()
    : super(
        InitialState(
          items: [
            Item(text: 'A', isSelected: false),
            Item(text: 'B', isSelected: false),
            Item(text: 'C', isSelected: false),
            Item(text: 'D', isSelected: false),
            Item(text: 'E', isSelected: false),
            Item(text: 'F', isSelected: false),
            Item(text: 'G', isSelected: false),
            Item(text: 'H', isSelected: false),
            Item(text: 'I', isSelected: false),
            Item(text: 'J', isSelected: false),
            Item(text: 'K', isSelected: false),
          ],
        ),
      );

  void toggleItem(int index) {
    final List<Item> updatedList = List.from(state.items);
    final Item currentItem = updatedList[index];

    updatedList[index] = Item(
      text: currentItem.text,
      isSelected: !currentItem.isSelected,
    );

    emit(UpdateState(items: updatedList));
  }
}
