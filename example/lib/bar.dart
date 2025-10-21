import 'package:json_schema_gen/annotation.dart';

@Banana()
@JsonSchema()
class Bar {
  /// Lorem ipsum dolor sit amet and so on.
  final String name;
  final int age;
  final List<String> tags;

  /// When the thing was created.
  /// Another line for a multi line doc comment.
  final DateTime createdAt;
  final int? strength;
  final Set<String>? skills;
  final Map<String, String> metadata;

  const Bar({
    required this.name,
    required this.age,
    this.tags = const [],
    required this.createdAt,
    required this.strength,
    this.skills,
    required this.metadata,
  });

  factory Bar.fromJson(Map<String, dynamic> json) => Bar(
    name: json['name'],
    age: json['age'],
    tags: json['tags'],
    createdAt: json['createdAt'],
    strength: json['strength'],
    skills: json['skills'],
    metadata: json['metadata'],
  );
}
