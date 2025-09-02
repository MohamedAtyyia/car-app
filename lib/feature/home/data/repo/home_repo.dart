import 'package:car_app/feature/home/data/model/car_model.dart';

class HomeRepo {
  Future<Car> fetchCar() async {
    await Future.delayed(const Duration(milliseconds: 500)); 
    return Car(name: "Toyota", year: 2020);
  }
}
