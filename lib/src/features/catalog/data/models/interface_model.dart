import 'package:flutter_guide/src/core/enums/element_group_enum.dart';
import 'package:flutter_guide/src/features/catalog/data/models/component_model.dart';

/// A [ComponentModel] for interface samples, backed by a source file.
class InterfaceModel extends ComponentModel {
  /// Creates an [InterfaceModel].
  const InterfaceModel({
    required super.name,
    required super.type,
    required this.fileName,
    required super.sample,
    required this.description,
    this.group,
    super.icon,
  });

  /// Source file name backing the interface sample.
  final String fileName;

  /// Short line saying what the sample shows.
  final String description;

  /// Section of the elements catalog, or null for a UI.
  final ElementGroup? group;
}
