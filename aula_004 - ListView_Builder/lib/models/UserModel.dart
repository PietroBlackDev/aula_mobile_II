class UserModel {
  int id = 0;
  String firstName = '';
  String lastName = '';
  String image = '';
  String gender = '';

  UserModel();

  UserModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    image = json['image'];
    gender = json['gender'];
  }
}
