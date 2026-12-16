abstract class NameStates {
  final String name;
  const NameStates({required this.name});
}

class InitialState extends NameStates {
  const InitialState({required super.name});
}

class UpdateState extends NameStates {
  const UpdateState({required super.name});
}