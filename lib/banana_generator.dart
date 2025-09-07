import 'package:analyzer/dart/element/element2.dart'
    show Element2, ClassElement2;
import 'package:build/build.dart' show BuildStep, Builder;
import 'package:json_schema_gen/annotation.dart';
import 'package:source_gen/source_gen.dart'
    show ConstantReader, GeneratorForAnnotation, InvalidGenerationSourceError;

class BananaGenerator extends GeneratorForAnnotation<Banana> {
  final Map<String, dynamic> config;

  BananaGenerator(this.config);

  @override
  String generateForAnnotatedElement(
    Element2 element,
    ConstantReader annotation,
    BuildStep buildStep,
  ) {
    if (element is! ClassElement2) {
      throw InvalidGenerationSourceError(
        '@Banana can only be used on classes. "$element" is not a class.',
        element: element,
      );
    }
    print('##### Banana Generator ${element.displayName}');
    print(buildStep.allowedOutputs);
    final annotations = element.metadata2.annotations;

    final output =
        '''
// Banana [${element.displayName}]
// Annotations: $annotations
''';

    return output;
  }
}
