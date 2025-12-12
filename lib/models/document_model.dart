import 'package:objectbox/objectbox.dart';

@Entity()
class DocumentModel {
  @Id()
  int id;

  String title;
  String description;
  String imagePath;
  DateTime createdAt;

  DocumentModel({
    this.id = 0,
    required this.title,
    required this.description,
    required this.imagePath,
    required this.createdAt,
  });
}
