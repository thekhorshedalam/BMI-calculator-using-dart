import 'dart:io';

class Person {
  String _name;
  int _age;

  Person(this._name, this._age);

  String get name => _name;
  int get age => _age;
}

class Driver extends Person {
  String vehicle;

  Driver(String name, int age, this.vehicle) : super(name, age);

  String getInfo() {
    return 'Name: $name, Age: $age, Vehicle: $vehicle';
  }
}

abstract class Ride {
  double calculateFare(double distance);
}

class BikeRide implements Ride {
  @override
  double calculateFare(double distance) {
    return distance * 8.55;
  }
}

void printFare(Ride ride, double distance) {
  print('Fare: ${ride.calculateFare(distance)} Taka');
}

void main() {
  Driver driver = Driver('Rahim', 25, 'Bike');
  print(driver.getInfo());

  print('Enter distance (in KM):');
  double distance = double.parse(stdin.readLineSync()!);

  Ride ride = BikeRide();
  printFare(ride, distance);
}
