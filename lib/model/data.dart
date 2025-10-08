class MyData {
  final int id;
  final int idBook;
  final String firstName;
  final String lastName;


  MyData({
    required this.id,
    required this.idBook,
    required this.firstName,
    required this.lastName});

  factory MyData.fromJson(Map<String, dynamic> json) {
    return MyData(
      id: json['id'] as int,
      idBook: json['idBook'] as int,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
    );
  }

}