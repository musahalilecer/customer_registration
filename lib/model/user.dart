class User {
  late int? id;
  late String username;
  late String password;

  User(this.username, this.password, {this.id});

  User.fromJson(Map<String, dynamic> map){
    username = map['username'];
    password = map['password'];
  }

  Map<String, dynamic> toJson(){
    return{
      'username': username,
      'password': password
    };
  }
}