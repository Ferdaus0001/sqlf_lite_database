class NotesModel {
  final int? id;
  final String title;
  final int age;
  final String descrpation;
  final String email;

  NotesModel({
    this.id,
    required this.title,
    required this.age,
    required this.descrpation,
    required this.email,
  });

  // fromMap constructor
  factory NotesModel.fromMap(Map<String, dynamic> res) {
    return NotesModel(
      id: res['id'],
      title: res['title'],
      age: res['age'],
      descrpation: res['descrpation'],
      email: res['email'],
    );
  }

  // toMap (SQLite / API এর জন্য দরকার)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'age': age,
      'descrpation': descrpation,
      'email': email,
    };
  }
}
