class HomeState {
  final String gender;
  final double height;
  final int age;
  final int weight;

  HomeState({
    required this.gender,
    required this.height,
    required this.age,
    required this.weight,
  });

  HomeState copyWith({String? gender, double? height, int? age, int? weight}) {
    return HomeState(
      gender: gender ?? this.gender,
      height: height ?? this.height,
      age: age ?? this.age,
      weight: weight ?? this.weight,
    );
  }
}
