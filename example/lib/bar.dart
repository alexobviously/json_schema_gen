import 'package:json_schema_gen/annotation.dart';

@Banana()
@JsonSchema()
class Bar {
  final String name;
  final int age;
  final List<String> tags;

  const Bar({
    required this.name,
    required this.age,
    this.tags = const [],
  });

  factory Bar.fromJson(Map<String, dynamic> json) => Bar(
    name: json['name'],
    age: json['age'],
    tags: json['tags'],
  );
}
