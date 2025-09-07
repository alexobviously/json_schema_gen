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

  if (type.isDartCoreList) {
    return 'array';
  }

  if (type.isDartCoreMap) {
    return 'object';
  }

  return null;
}
