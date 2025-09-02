import 'package:car_app/feature/home/data/model/car_model.dart';
import 'package:car_app/feature/home/data/repo/home_repo.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Car Model Tests', () {
    test('Car.fromJson should return valid Car object', () {
      final json = {"name": "BMW", "year": 2022};
      final car = Car.fromJson(json);

      expect(car.name, "BMW");
      expect(car.year, 2022);
    });
  });

  group('Car Service Tests', () {
    test('fetchCar should return a Car object', () async {
      final homeRepo = HomeRepo();
      final car = await homeRepo.fetchCar();

      expect(car, isA<Car>());
      expect(car.name, "Toyota");
      expect(car.year, 2020);
    });
  });
}
