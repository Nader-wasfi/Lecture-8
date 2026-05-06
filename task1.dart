//Clinic System 
enum Specialization { General, Pediatric, Surgery }
abstract class Person {
  String name;
  int age;
  static int totalCount = 0;
  Person(this.name, this.age) {
    totalCount++;
  }
  void displayDetails();
}
abstract class Insurable {
  void applyInsurance();
}
class Doctor extends Person {
  Specialization specialization;
  Doctor(String name, int age, this.specialization) : super(name, age);

  @override
  void displayDetails() {
    print("Doctor: $name, Age: $age, Specialization: ${specialization.name}");
  }
}
class Patient extends Person implements Insurable {
  String? insuranceCompany;
  Patient(String name, int age, [this.insuranceCompany]) : super(name, age);
  @override
  void applyInsurance() {
    if (insuranceCompany != null) {
      print("Insurance Status: Covered by $insuranceCompany");
    } else {
      print("Insurance Status: No insurance");
    }
  }

  @override
  void displayDetails() {
    print("Patient: $name, Age: $age");
  }
}

void main() {
  List<Person> clinicMembers = [
    Doctor("Dr. Nader", 45, Specialization.Surgery),
    Doctor("Dr. Maria", 30, Specialization.Pediatric),
    Patient("Yusef", 12, "Allianz"),
    Patient("Susanna", 25)
  ];
  for (var person in clinicMembers) {
    person.displayDetails();
    if (person is Insurable) {
      (person as Insurable).applyInsurance();
    }
    print("--------------------");
  }
  print("Total number of persons: ${Person.totalCount}");
}