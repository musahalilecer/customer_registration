class Customer {
  int? id;
  late String name;
  late String surname;
  late String age;
  late String city;

 // Customer(this.name, this.surname, this.age, this.city, {this.id});
  Customer({this.id, required this.name, required this.surname, required this.age, required this.city});

  Customer.fromJson(Map<String, dynamic> map){
    id = map['id'];
    name = map['name'];
    surname = map['surname'];
    age = map['age'];
    city = map['city'];
  }

  Map<String, dynamic> toJson(){
    return {
      'name': name,
      'surname': surname,
      'age': age,
      'city': city,
    };
  }
}

