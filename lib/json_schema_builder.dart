// ignore_for_file: implementation_imports

import 'package:analyzer/dart/element/element2.dart';
import 'package:build/build.dart';
import 'package:json_schema_gen/type_checkers.dart';
import 'package:json_schema_gen/utils/types.dart';
import 'package:json_serializable/src/field_helpers.dart';
import 'package:json_serializable/src/json_key_utils.dart';
import 'package:nice_json/nice_json.dart';
import 'package:source_gen/source_gen.dart'
    show InvalidGenerationSourceError, LibraryReader;
import 'package:source_helper/source_helper.dart';

class JsonSchemaBuilder implements Builder {
  @override
  final buildExtensions = const {
    '.dart': ['.schema.json'],
  };

  @override
  Future<void> build(BuildStep buildStep) async {
    final lib = await buildStep.resolver.libraryFor(buildStep.inputId);
    final libReader = LibraryReader(lib);
    final input = buildStep.inputId;
    final resolver = buildStep.resolver;

    if (!await buildStep.canRead(input)) return;
    final parsed = await resolver.compilationUnitFor(input);

    final annotatedElements = libReader.annotatedWith(TypeCheckers.jsonSchema);
    if (annotatedElements.length > 1) {
      throw InvalidGenerationSourceError(
        'Multiple @JsonSchema annotations found in the same library',
        element: lib,
      );
    }
    if (annotatedElements.isEmpty) {
      return;
    }
    print(annotatedElements.first.element);
    if (annotatedElements.first.element is! ClassElement2) {
      throw InvalidGenerationSourceError(
        '@JsonSchema can only be used on classes. "${annotatedElements.first}" is not a class.',
        element: lib,
      );
    }
    final element = annotatedElements.first.element as ClassElement2;

    final fieldSet = createSortedFieldSet(element);
    final baseE = fieldSet.first.baseElement.enclosingElement2;
    print(baseE);

    final constructor = element.constructors2
        .where((e) => e.name3 == 'new')
        .first;

    final constructorParams = constructor.formalParameters;
    for (final param in constructorParams) {
      print({
        'name': param.name3,
        'type': param.type,
        'required': param.isRequired,
      });
    }
    final requiredProperties = constructorParams
        .where((e) => e.isRequired)
        .map((e) => e.name3)
        .toList();

    final outputId = input.changeExtension('.schema.json');

    final data = {
      r'$schema': 'https://json-schema.org/draft/2020-12/schema',
      r'$id': '${baseE.name3!.snake}.schema.json',
      'type': 'object',
      'properties': {
        for (final field in fieldSet)
          field.name3!.snake: {
            'type': schemaTypeFor(field.type),
          },
        'required': requiredProperties,
      },
    };

    await buildStep.writeAsString(outputId, niceJson(data, indent: '  '));
  }
}
