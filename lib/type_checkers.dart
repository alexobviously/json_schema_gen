import 'package:json_schema_gen/annotation.dart';
import 'package:source_gen/source_gen.dart';

abstract class TypeCheckers {
  static const jsonSchema = TypeChecker.typeNamed(JsonSchema);
}
