import 'package:analyzer/dart/element/type.dart';

String? schemaTypeFor(DartType type) {
  if (type.isDartCoreString) {
    return 'string';
  }
  if (type.isDartCoreInt) {
    return 'integer';
  }
  if (type.isDartCoreDouble || type.isDartCoreNum) {
    return 'number';
  }

  if (type.isDartCoreBool) {
    return 'boolean';
  }

  if (type.isDartCoreList || type.isDartCoreSet || type.isDartCoreIterable) {
    return 'array';
  }

  if (type.isDartCoreMap) {
    return 'object';
  }

  return switch (type.toString()) {
    'DateTime' => 'string',
    _ => null,
  };
}

DartType? elementTypeOfListLike(DartType type) {
  if (type is! InterfaceType) return null;

  // Handle List<T>, Set<T>, Iterable<T>
  final isListLike =
      type.isDartCoreList || type.isDartCoreSet || type.isDartCoreIterable;

  if (isListLike && type.typeArguments.isNotEmpty) {
    return type.typeArguments.first; // e.g. String for List<String>
  }
  return null;
}

({DartType key, DartType value})? keyValueTypesOfMap(DartType type) {
  if (type is! InterfaceType) return null;
  if (!type.isDartCoreMap || type.typeArguments.length != 2) return null;
  return (key: type.typeArguments[0], value: type.typeArguments[1]);
}
