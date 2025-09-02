class Car {
  final String name;
  final int year;

  Car({required this.name, required this.year});

  factory Car.fromJson(Map<String, dynamic> json) {
    return Car(
      name: json['name'],
      year: json['year'],
    );
  }
}
