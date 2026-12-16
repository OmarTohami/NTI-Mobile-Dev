class Item {
  final String text;
  final bool isSelected;

  const Item({required this.text, required this.isSelected});
}

abstract class ItemsStates {
  final List<Item> items;
  const ItemsStates({required this.items});
}

class InitialState extends ItemsStates {
  const InitialState({required super.items});
}

class UpdateState extends ItemsStates {
  const UpdateState({required super.items});
}