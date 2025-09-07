import 'package:build/build.dart';
import 'package:json_schema_gen/banana_generator.dart';
import 'package:json_schema_gen/json_schema_builder.dart';
import 'package:source_gen/source_gen.dart' show LibraryBuilder;

Builder bananaBuilder(BuilderOptions options) => LibraryBuilder(
  BananaGenerator(options.config),
  generatedExtension: '.banana.txt',
);

Builder jsonSchemaBuilder(BuilderOptions options) => JsonSchemaBuilder();
